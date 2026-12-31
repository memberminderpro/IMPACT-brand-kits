# Contributing

## Branches and merges

- Work on `type/short-description`, where type is a Conventional Commit type:
  `feat/isn-event-banner`, `fix/ibc-signature-color`, `docs/print-notes`.
- Open a pull request into `main`. Merges are squashed, so the PR title becomes
  the commit message.
- Change one brand per pull request. The title goes into the main changelog and
  into the changelog of every kit whose folder the pull request touches.

## Changing a kit

- Get the design approved before you open the pull request.
- When a logo, icon, color or font changes, update everything that shows it:
  SVG, PNG, JPEG and PDF, the brand guide, `brand.tokens.json`, `brand.yaml`,
  `ai-skill/SKILL.md` and the kit's README.
- Edit only `SKILL.md` in `ai-skill/`. The packaging script adds the logos, fonts
  and `brand.yaml` from the kit, and stops if `SKILL.md` names a file or a color
  the kit does not have.
- Keep the file names. People and websites link to them. Renaming or removing a
  file is a breaking change.
- Outline the lettering in SVG and PDF logos, so they need no fonts.
- Add only fonts whose license allows sharing, and include the license file.
- Don't commit zip files. Releases carry them.

## PR titles

Release Please reads the merged title to decide the version and to write the
changelog. Write the title as the line you would be willing to publish:

```
fix(ibc): correct the navy in the email signature
feat(isn): add an event banner
fix(site): repair the download links
```

| Title | Use it for | Version |
|---|---|---|
| `fix:` | A wrong or broken file | 1.0.0 to 1.0.1 |
| `feat:` | New files, sizes, colors, rules or site pages | 1.0.0 to 1.1.0 |
| `feat!:` or `fix!:` | A replaced logo or color, or a renamed or removed file | 1.0.0 to 2.0.0 |
| `docs:` `chore:` `ci:` `build:` `refactor:` `test:` `style:` | Everything that does not change a kit or the site for its users | No release |

The scope tells readers of the main changelog what changed. A title that makes a
release must name it:

| Scope | Folder |
|---|---|
| `ims` | `impact-membership-solutions` |
| `isn` | `impact-speakers-network` |
| `ibc` | `impact-business-connect` |
| `site` | `impact-brand-kit-site`, when no kit changed |
| `setup` or `scripts/package.sh` | `setup`, when no kit and no site file changed |

- The folder decides which kit gets the new version, not the scope.
- When a kit change also updates the site's copy of the file, use the kit's scope.
- If one change must touch several kits, name each one: `fix(ims,isn): ...`.
- If a change touches no kit, the site or `setup`, use a type that makes no release.
- If the pull request has only one commit, GitHub uses that commit's message as
  the merged title, so it must follow the same rules.

## Versions and releases

Each kit has its own version, which changes only when that kit changes. The
repository has a version too, which changes when any kit, the site or `setup` changes. The
numbers move separately: repository 1.4.0 can hold a kit that is still at 1.0.1.

| Version of | Changelog | Tag |
|---|---|---|
| The repository | `CHANGELOG.md`, every change with its brand | `v1.0.0` |
| Impact Membership Solutions | `impact-membership-solutions/CHANGELOG.md` | `impact-membership-solutions-v1.0.0` |
| Impact Speakers Network | `impact-speakers-network/CHANGELOG.md` | `impact-speakers-network-v1.0.0` |
| Impact Business Connect | `impact-business-connect/CHANGELOG.md` | `impact-business-connect-v1.0.0` |

1. A `feat:` or `fix:` merge makes Release Please open or update one release PR.
   It lists the new version of the repository and of every kit that changed.
   Each version goes up once, by the largest change waiting.
2. Merging the release PR creates a tag and a draft release for the repository and
   for each of those kits. That merge is the maintainer's decision.
3. Each kit tag builds that kit's zip, its AI skill zip and its AI guide, attaches
   them to the draft, and publishes it. The repository release has the main
   changelog entry, `IMPACT-Brand-Kits.zip` (all three kits in one folder, with the
   files in `setup`), and each kit's AI skill and guide under names without a version.
   Keep those file names, because the README and the AI instructions link to them.

A published release is locked: nobody can add or replace its files. If one is
wrong, release a new version.

Release Please owns the version numbers, the changelogs, the tags and
`.release-please-manifest.json`. Do not edit them.

## Instructions for AI tools

The prompt at the top of the README sends AI tools to
https://brand.memberminder.pro/impact/agent-instructions.md. That address serves
`docs/ai/agent-documentation.md` from `main`, so edit the file here: a change works within
about 10 minutes of the merge. Don't move or rename the file. `scripts/package.sh` checks that
the file and download links in it, in the README and in `setup` lead to a real file.

## Build a zip on your computer

```sh
scripts/package.sh                          # every kit
scripts/package.sh impact-speakers-network  # one kit
```

The kit zips, AI skill zips and AI guides go to `build/`, which git ignores. The script needs `jq`, `zip` and
`unzip`.

## Checks

| Check | What it enforces |
|---|---|
| `branch-name` | `type/short-description` |
| `pr-title` | Conventional Commit title |
| `secret-scan` | No secrets in the files or the history |
| `package` | All three kits and their AI skills build cleanly |
| `title-scope` | A title that makes a release names the kit that changed, `site` or `setup` |

All five live in `.github/workflows`. The first three, and the Release Please
workflow, are copies of the organization's shared versions. This repository is
public and cannot call those directly, so copy later changes over by hand.
