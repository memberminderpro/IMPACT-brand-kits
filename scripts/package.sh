#!/usr/bin/env bash
# Build the download for one kit, or for all of them:
#
#   scripts/package.sh                          every kit
#   scripts/package.sh impact-speakers-network  one kit
#
# Writes three files for each kit. The version comes from
# .release-please-manifest.json.
#
#   build/<kit>-v<version>.zip           the kit, in one folder named after it
#   build/<kit>-ai-skill-v<version>.zip  the brand skill for Claude, ChatGPT and
#                                        other AI tools: ai-skill/SKILL.md with
#                                        the kit files it needs
#   build/<kit>-ai-guide-v<version>.md   the same instructions as one text file,
#                                        for AI tools that cannot load a skill
#
# With every kit, it also writes the download for people who are not technical:
#
#   build/IMPACT-Brand-Kits.zip          all three kits in one folder, with the
#                                        files in setup/. An AI app that opens the
#                                        folder finds its instructions there.
#   build/<kit>-skill.zip, <kit>-guide.md  each kit's AI skill and guide again,
#                                        under names without a version, so that a
#                                        link to the Latest release always works.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
build="$root/build"
kits=(impact-membership-solutions impact-speakers-network impact-business-connect)
all=1

if [ $# -gt 0 ]; then
  found=""
  for kit in "${kits[@]}"; do [ "$kit" = "$1" ] && found=1; done
  [ -n "$found" ] || { echo "Unknown kit: $1. Use one of: ${kits[*]}" >&2; exit 1; }
  kits=("$1")
  all=""
fi

mkdir -p "$build"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# Some AI tools refuse uploads with spaces, brackets or @ in a file name. The skill
# uses plain names, in its files and in the text that points to them.
plain_names() {
  sed -e 's|fonts/\([A-Za-z]*\) \([A-Za-z]*\)/|fonts/\1-\2/|g' -e 's/\[[a-z,]*\]\.ttf/-Variable.ttf/g' -e 's/@\([0-9]\)x/-\1x/g'
}

# Copy the kit files the skill needs, at the paths brand.yaml gives them.
fill_skill() { # kit folder, skill folder
  local file to
  (cd "$1" && {
    find . -type f ! -path '*/.*' ! -name Thumbs.db \( \
      -path './brand.yaml' -o -path './brand.tokens.json' \
      -o -path '*/svg/*.svg' -o -path '*/web-and-app/*' \
      -o -path '*/png/*@4x.png' -o -path '*/png/lockup/*-1600w.png' \
      -o -path '*/social/*.svg' -o -path '*/social/*.png' \
      -o -path './email/*.png' -o -path '*icon/*-icon-1024.png' \)
    # The fonts brand.yaml lists, each with its license.
    sed -n 's|^ *- path: \(fonts/.*\)$|\1|p' brand.yaml | while IFS= read -r file; do
      echo "$file"
      echo "$(dirname "$file")/OFL.txt"
    done | sort -u
  }) | while IFS= read -r file; do
    to="$2/$(plain_names <<<"$file")"
    mkdir -p "$(dirname "$to")"
    cp "$1/$file" "$to"
  done
  plain_names < "$1/brand.yaml" > "$2/brand.yaml"
  plain_names < "$1/ai-skill/SKILL.md" > "$2/SKILL.md"
}

# Stop when the skill names a file it does not hold or a color the kit does not have.
check_skill() { # skill folder
  local path color bad=""
  [ "$(sed -n 's/^name: //p' "$1/SKILL.md")" = "$(basename "$1")" ] || { echo "The name in SKILL.md must be $(basename "$1")" >&2; bad=1; }
  if (cd "$1" && find . -type f | grep '[^A-Za-z0-9._/-]') >&2; then echo "$(basename "$1") needs plain file names" >&2; bad=1; fi
  while IFS= read -r path; do
    [ -e "$1/$path" ] || { echo "$(basename "$1") has no $path" >&2; bad=1; }
  done < <(
    grep -oE '`[^` ]+/[^` ]*`' "$1/SKILL.md" | tr -d '`' | grep -vE '^(png|svg)/$'
    grep -oE '(ims-[a-z-]+|svg|icon|social|fonts)/[^#}]+\.(svg|ttf)|[a-z-]+/web-and-app' "$1/brand.yaml"
  )
  while IFS= read -r color; do
    grep -qiF "$color" "$1/brand.yaml" "$1/brand.tokens.json" || { echo "$(basename "$1") uses $color, which is not in the kit" >&2; bad=1; }
  done < <(grep -oE '#[0-9A-Fa-f]{6}' "$1/SKILL.md" | sort -u)
  [ -z "$bad" ]
}

for kit in "${kits[@]}"; do
  version="$(jq -er --arg kit "$kit" '.[$kit]' "$root/.release-please-manifest.json")"
  zip="$build/$kit-v$version.zip"
  rm -f "$zip"

  # Hidden files are operating system leftovers. They never ship. The skill has its
  # own zip.
  (cd "$root" && find "$kit" -type f ! -path '*/.*' ! -path "$kit/ai-skill/*" ! -name Thumbs.db | LC_ALL=C sort | zip -qX "$zip" -@)

  names="$(unzip -Z1 "$zip")"
  [ "$(cut -d/ -f1 <<<"$names" | sort -u)" = "$kit" ] || { echo "$zip must hold one folder: $kit" >&2; exit 1; }
  for need in brand.tokens.json brand.yaml CHANGELOG.md; do
    grep -qxF "$kit/$need" <<<"$names" || { echo "$zip is missing $need" >&2; exit 1; }
  done
  echo "built build/$(basename "$zip") ($(wc -l <<<"$names" | tr -d ' ') files)"

  skill="$kit-brand"
  zip="$build/$kit-ai-skill-v$version.zip"
  rm -f "$zip"
  mkdir "$work/$skill"
  fill_skill "$root/$kit" "$work/$skill"
  check_skill "$work/$skill"
  (cd "$work" && find "$skill" -type f | LC_ALL=C sort | zip -qX "$zip" -@)
  echo "built build/$(basename "$zip") ($(unzip -Z1 "$zip" | wc -l | tr -d ' ') files)"

  guide="$build/$kit-ai-guide-v$version.md"
  {
    # The instructions without their heading block, then the brand file.
    awk 'on; /^---$/ && ++n == 2 { on = 1 }' "$root/$kit/ai-skill/SKILL.md"
    printf '\n## The brand file, brand.yaml\n\n```yaml\n'
    cat "$root/$kit/brand.yaml"
    printf '```\n'
  } | sed '1{/^$/d;}' > "$guide"
  echo "built build/$(basename "$guide")"
done

[ -n "$all" ] || exit 0

version="$(jq -er '.["."]' "$root/.release-please-manifest.json")"
# The version is in the folder name, so a new download never replaces a folder that
# holds somebody's work.
folder="IMPACT Brand Kits $version"
zip="$build/IMPACT-Brand-Kits.zip"
rm -f "$zip"
mkdir -p "$work/$folder/For other AI tools"
cp "$root/setup/AGENTS.md" "$root/setup/CLAUDE.md" "$work/$folder/"
sed -e "s/@FOLDER@/$folder/g" -e "s/@VERSION@/$version/g" "$root/setup/START HERE.html" > "$work/$folder/START HERE.html"
# The start page carries its own logo and fonts, so it still looks right for somebody
# who keeps only one kit.
(cd "$root" && perl -MMIME::Base64 -0pi -e '
  my %type = (svg => "image/svg+xml", woff2 => "font/woff2");
  s{(src="|url\(")(impact-[^"]+)"}{
    my ($open, $path) = ($1, $2);
    $path =~ s/%20/ /g;
    my ($ext) = $path =~ /\.(\w+)$/;
    open my $file, "<:raw", $path or die "The start page needs $path\n";
    local $/;
    $open . "data:" . ($type{$ext} // die "No type for $path\n") . ";base64," . encode_base64(<$file>, "") . "\""
  }ge' "$work/$folder/START HERE.html")
for kit in "${kits[@]}"; do
  kit_version="$(jq -er --arg kit "$kit" '.[$kit]' "$root/.release-please-manifest.json")"
  unzip -q "$build/$kit-v$kit_version.zip" -d "$work/$folder"
  cp "$root/$kit/ai-skill/SKILL.md" "$work/$folder/$kit/SKILL.md"
  # For an AI that takes attachments only: the guide with the main logo.
  chat="$work/$folder/For other AI tools/$kit"
  mkdir "$chat"
  cp "$build/$kit-ai-guide-v$kit_version.md" "$chat/$kit-guide.md"
  for ground in dark light; do
    cp "$root/$kit"/ims-logos/A-one-line/png/*-on-$ground@4x.png "$chat/logo-on-$ground.png" 2>/dev/null ||
      cp "$root/$kit"/png/lockup/*-on-$ground-1600w.png "$chat/logo-on-$ground.png"
  done
done
# AGENTS.md must lead to every kit, and the start page must be filled in.
for kit in "${kits[@]}"; do
  grep -qF "\`$kit/SKILL.md\`" "$work/$folder/AGENTS.md" || { echo "setup/AGENTS.md does not name $kit/SKILL.md" >&2; exit 1; }
done
grep -qF "$folder" "$work/$folder/START HERE.html" || { echo "The start page does not name $folder" >&2; exit 1; }
[ "$(grep -oE '(src="|url\(")data:[a-z0-9/+]+;base64,.{100}' "$work/$folder/START HERE.html" | wc -l | tr -d ' ')" = 3 ] ||
  { echo "The start page must carry its logo and two fonts" >&2; exit 1; }
# Every file AGENTS.md and the skills name must be in the folder.
missing="$(cd "$work/$folder" && {
  grep -oE '`impact-[^`]+`' AGENTS.md | tr -d '`'
  for kit in "${kits[@]}"; do
    grep -oE '`[^` ]+/[^` ]*`' "$kit/SKILL.md" | tr -d '`' | grep -vE '^(png|svg)/$' | sed "s|^|$kit/|"
  done
} | while IFS= read -r path; do [ -e "$path" ] || echo "$path"; done)"
[ -z "$missing" ] || { echo "$folder is missing: $missing" >&2; exit 1; }
(cd "$work" && find "$folder" -type f | LC_ALL=C sort | zip -qX "$zip" -@)
echo "built build/$(basename "$zip") ($(unzip -Z1 "$zip" | wc -l | tr -d ' ') files)"

for kit in "${kits[@]}"; do
  kit_version="$(jq -er --arg kit "$kit" '.[$kit]' "$root/.release-please-manifest.json")"
  cp "$build/$kit-ai-skill-v$kit_version.zip" "$build/$kit-skill.zip"
  cp "$build/$kit-ai-guide-v$kit_version.md" "$build/$kit-guide.md"
done

# Every link that people and AI tools follow must lead to a file in this repository
# or to a file that the release workflow attaches to the repository release.
downloads=" IMPACT-Brand-Kits.zip $(printf '%s-skill.zip %s-guide.md ' $(for kit in "${kits[@]}"; do echo "$kit" "$kit"; done))"
repo=https://github.com/memberminderpro/IMPACT-brand-kits
raw=https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main
instructions=https://brand.memberminder.pro/impact/agent-instructions.md  # serves docs/ai/agent-documentation.md from main
docs=("$root/README.md" "$root/docs/ai/agent-documentation.md" "$root/setup/AGENTS.md" "$root/setup/START HERE.html")
links="$(grep -ohE "($repo/(blob/main|releases/latest/download)|$raw)/[^] )|\"<>]+|$instructions" "${docs[@]}" | sed 's/[.,]$//' | sort -u)"
for need in "$raw/" "$instructions" "$repo/releases/latest/download/IMPACT-Brand-Kits.zip"; do
  grep -qF "$need" <<<"$links" || { echo "No link to $need in the instructions" >&2; exit 1; }
done
# The README also links to files by their path. ../../ leads to a GitHub page.
links="$links
$(grep -oE '(\]\(|src="|srcset=")[^)"#]+' "$root/README.md" | sed -E -e 's/^(\]\(|src(set)?=")//' -e 's/%20/ /g' | grep -vE '^(https?:|\.\./\.\./)' | sort -u | sed "s|^|$repo/blob/main/|")"
while IFS= read -r link; do
  case "$link" in
    "$repo/releases/"*)
      file="$build/${link##*/}"
      [[ "$downloads" == *" ${link##*/} "* ]] || file=not-attached ;;
    "$instructions")    file="$root/docs/ai/agent-documentation.md" ;;
    "$raw/"*)           file="$root/${link#"$raw"/}" ;;
    *)                  file="$root/${link#"$repo"/blob/main/}" ;;
  esac
  [ -e "$file" ] || { echo "This link leads nowhere: $link" >&2; exit 1; }
done <<<"$links"
echo "checked $(wc -l <<<"$links" | tr -d ' ') links"
