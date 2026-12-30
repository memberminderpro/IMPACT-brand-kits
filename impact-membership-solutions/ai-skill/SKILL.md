---
name: impact-membership-solutions-brand
description: >-
  Apply the IMPACT Membership Solutions (IMS) brand: logos, colors, fonts, layout and voice. Use this skill whenever someone writes, designs or reviews anything for IMPACT Membership Solutions or IMS, including social posts, emails, slides, flyers, documents, web pages, ads and images, even if they don't mention the brand or a style guide. Use it to check a web page, file, screenshot or draft against the IMS brand. Also use it for questions about IMS colors, fonts, logo files or approved names. Not for IMPACT Speakers Network or IMPACT Business Connect.
---

# IMPACT Membership Solutions brand

Make everything for IMPACT Membership Solutions (IMS) look and read like the brand. It is a Member Minder Pro, LLC brand, and the parent brand of IMPACT Speakers Network and IMPACT Business Connect. Those two have their own colors and fonts, so don't use this skill for them.

The files in this folder are the source of truth, so use their values instead of memory or a guess:

- `brand.yaml`: logo paths, colors, fonts and rules in one text file. Read it before you design anything.
- `brand.tokens.json`: exact sizes, spacing and roles. Read it for web pages, app screens and detailed layouts.
- The logo, icon and font files listed below.

The full kit has more: JPEG, PDF, print and one-color files, other sizes, and the brand guide PDF. When you need a file
that is not in this folder:

1. If this folder has a `kit-location.txt`, it gives the place of the full kit on this computer. Look there first.
2. If not, or if the file isn't there, find it at
   https://github.com/memberminderpro/IMPACT-brand-kits/tree/main/impact-membership-solutions and download only
   what you need. The direct address of a file is
   https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ and its
   path in that folder. Say which files you downloaded and where you saved them.
3. If you can't download it, give the person the link to the file, so they can download it and add it to the chat.

Do the same if you were given only this text and not the files. Until you have the real logo, leave a labeled space for
it.

## How to work

1. Work out what the piece is, where it will appear and whether its background is dark or light. The dark look is the
   default. Use the light look for printed documents, letters and email, or when asked.
2. Pick the logo by the background directly behind it.
3. Build with the colors, fonts and layout rules below.
4. Write the words by the rules under "Words".
5. Go through "Check before you hand it over" and fix what fails.
6. Hand it over with a short note of anything you had to assume, replace or leave blank.

If a request breaks a brand rule, say which rule in one sentence and offer the closest version that follows it. The
person asking may have approval you can't see, so let them decide.

## Logo

| Use | On dark | On light |
|---|---|---|
| Logo A, one line: websites and wide spaces | `ims-logos/A-one-line/svg/ims-lockup-one-line-on-dark.svg` | `ims-logos/A-one-line/svg/ims-lockup-one-line-on-light.svg` |
| Logo B, two lines: narrow or small spaces | `ims-logos/B-two-line/svg/ims-lockup-two-line-on-dark.svg` | `ims-logos/B-two-line/svg/ims-lockup-two-line-on-light.svg` |
| Icon: app icons and spaces too small for the logo | `ims-icon/svg/ims-icon.svg` | Same file |
| Icon at 48, 32 or 16 px | `ims-icon/svg/ims-icon-small-48.svg`, `ims-icon/svg/ims-icon-small-32.svg`, `ims-icon/svg/ims-icon-small-16.svg` | Same files |
| Social profile picture | `ims-logos/social/ims-profile-picture-800x800.png` | Same file |

Where SVG is not accepted, use the PNG with the same name and `@4x` at the end, in the `png/` folder beside `svg/`.

- Place the real file. Never type the name out as a logo, redraw it, or ask an image generator to draw it. Image
  generators get the lettering wrong: leave empty space in the picture and place the file on top.
- Don't stretch, tilt, recolor or rearrange it, and don't add effects.
- Leave empty space of half the logo's height on every side. For planning, logo A is 257.6 × 32 units (about 8 : 1)
  and logo B is 122.1 × 32 (about 3.8 : 1).
- Smallest size, as people will see it: logo A 225 px wide on screen or 62 mm in print, logo B 107 px or 30 mm. Below
  that, use the icon. These sizes and the empty space are working values, not final.
- The icon in the logo and the standalone icon are drawn differently. Don't swap them or cut one out of the other.
- The 48, 32 and 16 px icons are separate drawings. Never shrink the large one to those sizes.
- The icon has square corners. Phones and social sites round it themselves.
- Use the `mono` files only for one-color jobs, such as engraving, stamps and one-ink printing.
- Use this alt text: "IMPACT Membership Solutions, a Member Minder Pro company" for logo A, and "IMPACT
  Membership Solutions" for logo B and the icon.

## Colors

| Color | Hex | Use it for |
|---|---|---|
| Navy | `#071725` | Main dark background. Text on gold |
| Ink | `#11293A` | Headings and text on paper and white |
| Navy 2 | `#0C2234` | Second dark background |
| Paper | `#F5F1E8` | Light background |
| Warm white | `#FFFEFA` | Text on navy. Use it instead of pure white |
| Gold | `#C49A4A` | The only accent: buttons, thin lines, graphics |
| Light gold | `#EAD39B` | Gold text on navy |
| Deep gold | `#7D5D29` | Gold text on paper |
| Serif gold | `#A97F35` | The Georgia accent line on paper, 24 px and larger only |

Text on gold is navy, never white: white on gold is too faint to read.

Keep text contrast at 4.5:1 or higher, and 3:1 for large text and meaningful graphics. Don't add colors that are not in
`brand.yaml` or `brand.tokens.json`.

## Fonts

| Font | Use it for |
|---|---|
| Manrope, weight 500 | Headings. Tight lines, about 0.97 |
| DM Sans | All other text: weight 400 with loose lines, about 1.7. Buttons and section labels 700 |
| Georgia italic | One accent line in a heading, always the last line |
| Bebas Neue | Never. It is only inside the logo artwork |

Georgia is already on most computers, so it is not in this folder. Never set body text in capitals.

The font files are in `fonts/`. Install or embed them when you can. If the tool can't use them, pick the nearest plain
font it has, and say so, because the person may need to change it before publishing.

## Layout

- Largest web sizes in px: main heading 94, section heading 72, form title 34, card title 28, lead paragraph 18, text
  13, section label 11. Scale them down on phones. Posters, slides and social pictures need their own sizes: keep the
  same order of importance.
- Square corners on everything: buttons, cards, pictures and frames.
- Divide content with thin lines, not boxes and shadows.
- Open each section of a page or document with a two-digit number, a thin gold line and the section name in capitals.
- The faint blueprint grid goes behind navy areas only, never on paper.
- Leave plenty of empty space. No emoji, including in social posts.

## Words

- **Voice:** declarative and diagnostic. Make a short claim, then reframe it. State what is true, name the real
  problem, then show the better way to see it. No hype, no exclamation marks, no stacked adjectives.
- **Pattern to follow** (an example, not approved copy): "Members rarely leave over price. They leave when belonging
  stops being useful."
- **One offer only:** "Book a Membership Architecture Session ↗", or "Book a Session ↗" where space is tight. Put
  the web address with it in a post. Never add a second offer beside it.
- **Write these names exactly:** Membership Architecture™, Membership Intelligence™, Membership Architecture
  Platform™, Companion Club Model (no ™).
- **The five systems, always in this order:** Attraction, Engagement, Retention, Flexible Pathways, Rediscovery.
- Website: https://www.impactmembershipsolutions.com/

- Don't make up facts. Prices, dates, member numbers, results, quotes, names and web addresses come from the person
  asking. Mark a missing one clearly, like `[event date]`.
- Don't use the ® symbol.

## Common jobs

- **Social post:** navy background, one short Manrope heading with a Georgia italic last line in light gold, logo A or
  B small in a corner. Caption: claim, reframe, then the one offer.
- **Slides:** navy title and section slides, navy or paper content slides, one idea on each. Number the sections.
- **Document or letter:** paper or white background, ink text, deep gold for small accents, logo A on-light at the
  top.
- **Web page:** take sizes and spacing from `brand.tokens.json`. Use one gold button with navy text.
- **HTML email:** light look, on-light logo as a PNG, brand fonts first with Arial after them, because many email apps
  block web fonts. One gold button with navy text, square corners. Email needs the logo at a web address: ask for it.
- **Picture prompt for an image generator:** describe the subject, deep navy surroundings, warm gold light and empty
  space for text. Ask for no text and no logos in the picture.

## Check before you hand it over

- The logo is the real file, matches its background, has its empty space and is above the smallest size.
- Every color is a brand color, and text is easy to read on its background.
- Corners are square, gold is the only accent, and text on gold is navy.
- The Georgia line, if there is one, is the last line of the heading.
- There is one offer, the names have the right ™, and there is no emoji.
- No invented facts. Every gap is marked.
- You said what you assumed or replaced.

## Check something that already exists

People use this before something goes live, when a designer or developer says it's done, or when they review a flyer,
slides, an email or a post. Work out how exact you can be, because it depends on what they give you:

| They give you | How exact the check is |
|---|---|
| A web address, live or test site | The most exact. Read the page's code and styles for the real colors, fonts, sizes and logo files. If you get only the page's text, check the words, say that you couldn't check the design, and ask for a screenshot. If it needs a sign-in, ask for a file or a screenshot. |
| A code, text, Word or slide file | Exact for the words, and for the colors and fonts set in the file |
| A PDF | Good for logo choice, layout and words. Exact for colors and fonts only if you can read them from the file. |
| A screenshot or photo | Good for logo choice, layout and words. Colors, fonts and sizes are estimates: say so. |
| A link to a design tool, such as Canva | Open it if you can. If not, ask for a PDF of it. |

1. Compare it with the rules here and in `brand.yaml`. For a web page, use `brand.tokens.json` too. Look at the logo,
   colors and contrast, fonts, layout and words.
2. Start with the result in one sentence. Then list the problems, worst first. For each one give what breaks the rule,
   where it is, and the fix with the exact value or file.
3. Report a broken rule only when a rule here or in the kit files says so. Put your own suggestions in a separate, short
   list.
4. Say what you could not check, and why.

- The IMS empty space and smallest sizes are working values. If a problem depends on one of them, say that the value is
  not final.
- This is a review. Don't change the original unless they ask you to.
- If the piece belongs to a sister brand, say so, and don't judge it by these rules.

## When someone asks what you can do

Also use this when they have just added this skill or don't know what to ask. Explain each of these in plain words: when
it helps, what to give you, what they get back, and a prompt to copy. Offer only what you can do in this app.

- **Check something:** "Check https://www.impactmembershipsolutions.com/ against the IMPACT Membership Solutions brand. List only the
  problems, worst first."
- **Make something:** "Make a LinkedIn post and a matching picture for IMPACT Membership Solutions about why members leave."
- **Write or fix the words:** "Fix this text so it follows the IMPACT Membership Solutions brand, and tell me what you changed."
  You check names, ™, the one offer and the voice.
- **Answer a question:** "Which IMPACT Membership Solutions logo do I use on a white background, and how small can it be?"
