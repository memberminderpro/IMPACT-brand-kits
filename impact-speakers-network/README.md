# IMPACT Speakers Network — logo files

These files are for use outside the website: print, social media, email and documents.
The website itself draws the logo with inline SVG and CSS, not with these files.

The logo is the icon tile, IMPACT SPEAKERS NETWORK on one line, and IMPACT MEMBERSHIP SOLUTIONS beneath it.
Updated 2026-12-29 (approved by Rob): the color logos carry the new icon in place of the outline bars. The one-colour
logos use the same solid bars and baseline in one flat colour, with no tile and no shadow.

Every SVG and PDF has its text converted to shapes, so no fonts are needed to open or print them.

The icon in the logo and the icon on its own are two drawings of the same design. In the logo the bars are a little
larger, so the tile has less empty space around them. On its own the icon has full space around the bars. Do not cut
the icon out of the logo, and do not put the standalone icon into the logo.

## Which file to use

| Need | File |
|---|---|
| Color values, fonts, sizes and rules | `isn-brand-guide.pdf` |
| Exact values for design tools and code | `brand.tokens.json` |
| Logos, colors, fonts and rules in one text file | `brand.yaml` |
| Teach Claude, ChatGPT or another AI tool the brand | `impact-speakers-network-ai-skill-v….zip`, or `impact-speakers-network-ai-guide-v….md` for tools that cannot load a skill. Separate downloads in the same release |
| Font files | `fonts/` (see `fonts/README.txt`) |
| Logo on a white or light background | `svg/isn-lockup-on-light.svg`, `png/lockup/isn-lockup-on-light-*.png` |
| Logo on a navy or dark background | `svg/isn-lockup-on-dark.svg`, `png/lockup/isn-lockup-on-dark-*.png` |
| One-colour logo: navy, black or white | `svg/isn-lockup-mono-navy.svg`, `-mono-black.svg`, `-mono-white.svg` and matching PNGs |
| Logo as JPEG | `jpeg/lockup/`: `on-dark` has the navy background, `on-light` the pale blue one, `on-light-white-ground` a white one |
| Icon, any size | `icon/svg/isn-icon.svg` |
| Icon as PNG or JPEG | `icon/isn-icon-512.png`, `-1024.png`, `icon/print/` (2048, 4096, PDF), `icon/jpeg/` (512 to 4096) |
| Browser, phone and app icons | `icon/web-and-app/` (see `icon/README.txt`) |
| One-colour mark (solid bars) | `svg/isn-mark-mono-*.svg`, `png/mark/`, `jpeg/mark/` |
| Printing | `print/`: vector PDFs and 300 dpi PNGs |
| Social media profile picture | `social/isn-profile-picture-400x400`, `-800x800` (stays inside a circle crop) |
| LinkedIn cover | `social/isn-linkedin-cover-dark-1584x396`, `-light-` |
| Facebook cover | `social/isn-facebook-cover-dark-1640x624`, `-light-` |
| X (Twitter) header | `social/isn-x-header-dark-1500x500`, `-light-` |
| Link preview when the site is shared | `social/isn-link-preview-dark-1200x630`, `-light-` |
| X (Twitter) link preview, 2:1 | `social/isn-x-link-preview-dark-1200x600`, `-light-` |
| Email signature | `email/isn-email-signature-light-400x86` (white background), `-dark-` (navy). Set the image to 200 × 43 in the signature; the file is double size so it stays sharp. |

PNG logos have a transparent background and are 400, 800, 1600 and 3200 px wide. JPEG cannot be transparent, so those
logos have a background with space around them, at 1024, 2048 and 4096 px wide. Social and email images come as SVG, PNG and JPEG.
The logo is 230 × 32 units (about 7.2 : 1).

There is one icon for light and dark backgrounds. It is completely square: phones and CSS round the corners.

## Colours

Icon: tile #263155, shadow #171F3C, bars #A5D4F5 at the top to #A78BFA at the bottom. The same on every background.

Dark backgrounds (site tokens):

| Role | Hex | RGB | OKLCH |
|---|---|---|---|
| Navy background (`--color-base`) | #121A36 | 18 26 54 | 22.7% 0.056 269.6 |
| IMPACT MEMBERSHIP SOLUTIONS (`--color-tertiary`) | #A5D4F5 | 165 212 245 | 84.8% 0.067 239.2 |
| Name gradient, 40% stop | #A5C8F0 | 165 200 240 | 82.1% 0.068 252.0 |
| Name gradient, 75% stop | #C4A8F5 | 196 168 245 | 78.4% 0.111 300.6 |

IMPACT SPEAKERS NETWORK on dark is the speaker-name gradient: 135°, white → #A5C8F0 → #C4A8F5 → white.
On light it runs #03466E → #543595.

Light backgrounds (the site's defined light tokens):

| Role | Hex | RGB | OKLCH |
|---|---|---|---|
| Light background (`--color-light-field`) | #F2F8FC | 242 248 252 | 97.5% 0.009 242.9 |
| Name, start (`--color-light-tint-ink`) | #03466E | 3 70 110 | 38% 0.090 242.9 |
| Name, end (`--color-light-violet-ink`) | #543595 | 84 53 149 | 42% 0.150 293.5 |
| IMPACT MEMBERSHIP SOLUTIONS (`--color-light-tint-ink`) | #03466E | 3 70 110 | 38% 0.090 242.9 |

## Notes for printers

- Use the PDFs in `print/`. They are vector and print sharp at any size.
- The gradient logos print in full colour. For one-ink jobs (embroidery, engraving, stamps,
  single-colour shirts) use the one-colour navy, black or white files.
- Navy #121A36 converts straight to roughly C67 M52 Y0 K79. That is a calculated value, not a
  matched ink: ask the printer for a proof.

## Rules

- Smallest logo: 201 px wide on screen (28 px tall), 55 mm in print. Below that, use the icon on its own.
- Leave clear space around the logo of half the height of the logo.
- Don't stretch it, change its colours, or restack the lines.

Fonts: Bebas Neue (IMPACT SPEAKERS NETWORK), Manrope 600 (IMPACT MEMBERSHIP SOLUTIONS).
