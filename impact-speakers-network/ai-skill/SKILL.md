---
name: impact-speakers-network-brand
description: >-
  Apply the IMPACT Speakers Network (ISN) brand: logos, colors, fonts and layout. Use this skill whenever someone writes, designs or reviews anything for IMPACT Speakers Network or ISN, including speaker profiles, event flyers, social posts, emails, slides, documents, web pages, ads and images, even if they don't mention the brand or a style guide. Use it to check a web page, file, screenshot or draft against the ISN brand. Also use it for questions about ISN colors, fonts or logo files. Not for IMPACT Membership Solutions or IMPACT Business Connect.
---

# IMPACT Speakers Network brand

Make everything for IMPACT Speakers Network (ISN) look and read like the brand. It is an IMPACT Membership Solutions brand, owned by Member Minder Pro, LLC. Its sister brand, IMPACT Business Connect, has its own colors and fonts, so don't use this skill for it.

The files in this folder are the source of truth, so use their values instead of memory or a guess:

- `brand.yaml`: logo paths, colors, fonts and rules in one text file. Read it before you design anything.
- `brand.tokens.json`: exact sizes, spacing and roles. Read it for web pages, app screens and detailed layouts.
- The logo, icon, social, email signature and font files listed below.

The full kit has more: JPEG, PDF, print and one-color files, other sizes, and the brand guide PDF. When you need a file
that is not in this folder:

1. If this folder has a `kit-location.txt`, it gives the place of the full kit on this computer. Look there first.
2. If not, or if the file isn't there, find it at
   https://github.com/memberminderpro/IMPACT-brand-kits/tree/main/impact-speakers-network and download only
   what you need. The direct address of a file is
   https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/ and its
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
| Logo | `svg/isn-lockup-on-dark.svg` | `svg/isn-lockup-on-light.svg` |
| Logo where SVG is not accepted | `png/lockup/isn-lockup-on-dark-1600w.png` | `png/lockup/isn-lockup-on-light-1600w.png` |
| Icon: app icons and spaces too small for the logo | `icon/svg/isn-icon.svg` | Same file |
| Icon at 48, 32 or 16 px | `icon/svg/isn-icon-small-48.svg`, `icon/svg/isn-icon-small-32.svg`, `icon/svg/isn-icon-small-16.svg` | Same files |
| Social profile picture | `social/isn-profile-picture-800x800.png` | Same file |

- Place the real file. Never type the name out as a logo, redraw it, or ask an image generator to draw it. Image
  generators get the lettering wrong: leave empty space in the picture and place the file on top.
- Don't stretch, tilt, recolor or rearrange it, and don't add effects.
- Leave empty space of half the logo's height on every side. For planning, the logo is 230 × 32 units (about 7.2 : 1).
- Smallest size, as people will see it: 201 px wide on screen or 55 mm in print. Below that, use the icon.
- The icon in the logo and the standalone icon are drawn differently. Don't swap them or cut one out of the other.
- The 48, 32 and 16 px icons are separate drawings. Never shrink the large one to those sizes.
- The icon has square corners. Phones and social sites round it themselves.
- Use the `mono` files only for one-color jobs, such as engraving, stamps and one-ink printing.
- Use this alt text: "IMPACT Speakers Network, IMPACT Membership Solutions" for the logo, and "Impact Speakers
  Network" for the icon.

## Colors

| Color | Hex | Use it for |
|---|---|---|
| Navy | `#121A36` | Main dark background |
| Ink | `#191E30` | Headings and text on light and white |
| Soft white | `#F0F4FF` | Text on navy |
| Blue | `#4FA3E0` | The leading accent, on navy |
| Ice | `#A5D4F5` | Light accent and accent text on navy |
| Violet | `#A78BFA` | Paid Enhanced speaker profiles |
| Deep violet | `#7C6AF5` | Large text and graphics only |
| Light | `#F2F8FC` | Light background |
| Button, on navy | `#00578A` | Start of the main button, which runs to `#4A29B2` at 135 degrees. White text. Also good for accent text on light |
| Button, on light | `#090F27` | Start of the main button on light, which runs to `#4521AC` at 135 degrees. White text |
| Live green | `#6EE7A8` | Live status only, on navy |

Blue leads. Violet means "paid Enhanced profile", so don't use it as decoration beside a Basic speaker profile. Blue, ice
and violet are too faint for text on a light background: use ink or `#00578A` there.

Keep text contrast at 4.5:1 or higher, and 3:1 for large text and meaningful graphics. Don't add colors that are not in
`brand.yaml` or `brand.tokens.json`.

## Fonts

| Font | Use it for |
|---|---|
| Manrope | Headings and text. Main heading 800; other headings, buttons and labels 700; reading text 400 |
| Bebas Neue | Speaker names, plan titles and step numbers. Never sentences or paragraphs |
| Cormorant Garamond italic | Quotes only, always italic |

The font files are in `fonts/`. Install or embed them when you can. If the tool can't use them, pick the nearest plain
font it has, and say so, because the person may need to change it before publishing.

## Layout

- Largest web sizes in px: main heading 58, H2 36, H3 22, lead paragraph 17, text 15, buttons 13, labels 11. Scale
  them down on phones. Posters, slides and social pictures need their own sizes: keep the same order of importance.
- Buttons are pills, with fully rounded ends.
- Cards look like glass on navy: slightly lighter than the background, with a thin light border.

## Words

- **ISN has no approved voice guide yet.** Write in plain, clear, friendly sentences and follow any sample the person
  gives you. Don't present a tone, slogan or tagline as official ISN wording, and don't borrow the voice of
  IMPACT Membership Solutions.
- To say what ISN is, use the line from its link preview picture: "A curated directory of qualified speakers." It is a
  description, not a tagline. For more detail, ask or mark the gap.
- Write the name as "IMPACT Speakers Network", or ISN after the first mention. `brand.yaml` spells it "Impact" in
  places: use capitals in anything you make.
- Website: https://impactspeakersnetwork.com/

- Don't make up facts. Prices, dates, member numbers, results, quotes, names and web addresses come from the person
  asking. Mark a missing one clearly, like `[event date]`.
- Don't use the ® symbol.

## Common jobs

- **Social covers and link previews:** finished files are in `social/`, dark and light, for LinkedIn, Facebook, X and
  shared links. Use those before making a new one.
- **Email signature:** use `email/isn-email-signature-light-400x86.png`, or
  `email/isn-email-signature-dark-400x86.png` on a dark background. Show it at 200 × 43 px. The file is double size so
  it stays sharp.
- **Speaker flyer or post:** navy background, the speaker's name large in Bebas Neue, topic and details in Manrope,
  one quote at most in Cormorant Garamond italic, logo in a corner. Use only the biography and quotes you were given.
- **Document or letter:** light or white background, ink text, `#00578A` for small accents, on-light logo at the top.
- **Web page:** take sizes and spacing from `brand.tokens.json`.
- **HTML email:** light look, on-light logo as a PNG, brand fonts first with Arial after them, because many email apps
  block web fonts. Main button `#090F27` with white text. Email needs the logo at a web address: ask for it.
- **Picture prompt for an image generator:** describe the subject, deep navy surroundings, cool blue light and empty
  space for text. Ask for no text and no logos in the picture. Never generate a likeness of a real speaker: use their
  own photo.

## Check before you hand it over

- The logo is the real file, matches its background, has its empty space and is above the smallest size.
- Every color is a brand color, and text is easy to read on its background.
- Blue leads, and violet marks only Enhanced profiles and the end of the main button.
- Bebas Neue is on names, plan titles and step numbers only. Cormorant Garamond is on quotes only.
- Nothing is described as official ISN voice or a slogan.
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

- ISN has no approved voice guide, so don't report tone as a broken rule. You can offer a suggestion.
- This is a review. Don't change the original unless they ask you to.
- If the piece belongs to a sister brand, say so, and don't judge it by these rules.

## When someone asks what you can do

Also use this when they have just added this skill or don't know what to ask. Explain each of these in plain words: when
it helps, what to give you, what they get back, and a prompt to copy. Offer only what you can do in this app.

- **Check something:** "Check https://impactspeakersnetwork.com/ against the IMPACT Speakers Network brand. List only the problems,
  worst first."
- **Make something:** "Make a flyer for an IMPACT Speakers Network speaker. Ask me for the facts you need."
- **Write or fix the words:** "Fix this text so it follows the IMPACT Speakers Network brand, and tell me what you changed."
  You check the name, the facts and plain wording, not the tone.
- **Answer a question:** "Which IMPACT Speakers Network logo do I use on a white background, and how small can it be?"
