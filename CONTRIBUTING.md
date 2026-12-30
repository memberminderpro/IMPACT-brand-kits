# Contributing

## Branches and merges

- Work on `type/short-description`, where type is a Conventional Commit type:
  `feat/isn-event-banner`, `fix/ibc-signature-color`, `docs/print-notes`.
- Open a pull request into `main`. Merges are squashed, so the PR title becomes
  the commit message.
- Change one brand per pull request. The title goes into the changelog of every
  kit whose folder the pull request touches.

## Changing a kit

- Get the design approved before you open the pull request.
- When a logo, icon, color or font changes, update everything that shows it:
  SVG, PNG, JPEG and PDF, the brand guide, `brand.tokens.json`, `brand.yaml` and
  the kit's README.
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
```

| Title | Use it for | Version |
|---|---|---|
| `fix:` | A wrong or broken file | 1.0.0 to 1.0.1 |
| `feat:` | New files, sizes, colors or rules | 1.0.0 to 1.1.0 |
| `feat!:` or `fix!:` | A replaced logo or color, or a renamed or removed file | 1.0.0 to 2.0.0 |
| `docs:` `chore:` `ci:` `build:` `refactor:` `test:` `style:` | Everything that does not change a kit for its users | No release |

Scopes are `ims`, `isn` and `ibc`. The folder a change touches decides which kit
gets the new version. The scope is for readers.

## Versions and releases

Each kit has its own version, changelog, tag and release:

| Kit | Changelog | Tag |
|---|---|---|
| Impact Membership Solutions | `impact-membership-solutions/CHANGELOG.md` | `impact-membership-solutions-v1.0.0` |
| Impact Speakers Network | `impact-speakers-network/CHANGELOG.md` | `impact-speakers-network-v1.0.0` |
| Impact Business Connect | `impact-business-connect/CHANGELOG.md` | `impact-business-connect-v1.0.0` |

1. A `feat:` or `fix:` merge makes Release Please open or update one release PR.
   It lists the new version of every kit that changed.
2. Merging the release PR creates a tag and a release for each of those kits.
   That merge is the maintainer's decision.
3. Each tag builds that kit's zip and attaches it to the release.

Release Please owns the version numbers, the changelogs, the tags and
`.release-please-manifest.json`. Do not edit them.

## Build a zip on your computer

```sh
scripts/package.sh                          # every kit
scripts/package.sh impact-speakers-network  # one kit
```

The zips go to `build/`, which git ignores. The script needs `jq`, `zip` and
`unzip`.

## Checks

| Check | What it enforces |
|---|---|
| `branch-name` | `type/short-description` |
| `pr-title` | Conventional Commit title |
| `secret-scan` | No secrets in the files or the history |
| `package` | All three kits build into a clean zip |

The first three come from `memberminderpro/.github`. `package` lives here.
