# IMPACT brand kits: instructions for AI agents

You are here because someone asked you to read this page and follow it. They want you to use the approved IMPACT brand
kits. This page tells you what to ask them, what to do, and what to tell them if there is a step you can't do.

They may not be technical. Use plain words. Do every step you can yourself, and give them clicks, not terminal commands.
Save or install something only after they choose it.

## The three brands

| Brand | Short name | Folder and link name |
|---|---|---|
| IMPACT Membership Solutions, the parent brand | IMS | `impact-membership-solutions` |
| IMPACT Speakers Network | ISN | `impact-speakers-network` |
| IMPACT Business Connect | IBC | `impact-business-connect` |

## Step 1: Ask

First work out what you can do here: read web pages, save files on this person's computer, install skills. Then ask both
questions in one message, and wait for the answer. Skip a question they have already answered. If they came with a real
request, such as "what is the IMS gold?", do that first and ask afterwards.

> I can use the IMPACT brand kits with you. Two quick questions:
>
> **Which brand?** IMPACT Membership Solutions, IMPACT Speakers Network, IMPACT Business Connect, or all three.
>
> **What would you like?**
> 1. **Just ask or write.** I read the brand rules now and use them in this chat. Nothing is saved on your computer.
> 2. **Teach me the brand for next time.** We add a small skill, so you don't have to paste this again.
> 3. **Put the full kits on your computer.** You get every logo, icon and font, and the brand guides. The download is
>    about 40 MB. If you want this, where should they go? I suggest your Documents folder.
>
> If you're not sure, choose 1. You can add the others later.

They can choose more than one. If you can't save files on their computer, still offer 2 and 3, and say that you will
give them a link to click.

## Choice 1: Use the brand in this chat

Read the rules and the brand file for each brand they chose. For exact sizes and spacing, read the exact values too.

| Brand | Rules | Brand file | Exact values |
|---|---|---|---|
| IMS | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/brand.tokens.json |
| ISN | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.tokens.json |
| IBC | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/brand.tokens.json |

- Read the full text. If your web tool gives you a summary, get the file another way, because a summary loses exact
  values.
- File paths in the rules start from the brand's folder, not from `ai-skill`. For example, `brand.yaml` in the ISN rules
  is https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.yaml.
- This is enough to answer questions about colors, fonts, sizes, spacing, logo choice and wording, to write text, and to
  review a design. No logo or font files are needed for that.
- To make something with the logo in it, you need the real file. Get it from the brand's folder with the path in the
  rules. If you can't, give the person the link so they can save the picture and add it:

| Brand | Logo for a dark background | Logo for a light background |
|---|---|---|
| IMS | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ims-logos/A-one-line/png/ims-lockup-one-line-on-dark@4x.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ims-logos/A-one-line/png/ims-lockup-one-line-on-light@4x.png |
| ISN | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/png/lockup/isn-lockup-on-dark-1600w.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/png/lockup/isn-lockup-on-light-1600w.png |
| IBC | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/png/lockup/ibc-lockup-on-dark-1600w.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/png/lockup/ibc-lockup-on-light-1600w.png |

## Choice 2: Add the skills

A skill holds one brand's rules, main logos, icons and fonts. These links always give the newest version:

| Brand | Skill (zip) | Guide (one text file, no logos) |
|---|---|---|
| IMS | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-membership-solutions-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-membership-solutions-guide.md |
| ISN | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-speakers-network-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-speakers-network-guide.md |
| IBC | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-business-connect-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-business-connect-guide.md |

Find the app you are running in. Give the person only the steps for that app. If you don't know which app it is, ask.

| App | What to do |
|---|---|
| Claude Code | Do it yourself: unzip each skill into `~/.claude/skills/`. |
| Codex | Do it yourself: unzip each skill into `~/.agents/skills/`. |
| Another agent that loads skills from a folder | Do it yourself: unzip each skill into that agent's skills folder. |
| Claude app or website | The person does this. Click the skill link to download it, and don't open the zip. Turn on code execution in **Settings > Capabilities**. Open **Plugins**, choose **Add**, then **Upload plugin**, and pick the zip. If the sidebar has **Customize** instead: **Customize > Skills > + > Create skill > Upload a skill**. |
| ChatGPT Business, Enterprise, Healthcare or Edu | The person does this. Click the skill link to download it, and don't open the zip. Open **Plugins**, then **Skills**, choose **Add**, then **Upload from your computer**, and pick the zip. A workspace admin may have to allow it first. |
| ChatGPT on other plans, Gemini, Copilot and others | The person does this. Click the guide link to download it, then add that file to a project, or attach it to each new chat. Add the logo as well when the work needs one. |

If a Mac shows a folder in **Downloads** instead of a zip, Safari has already opened the zip. Tell the person to
right-click that folder, choose **Compress**, and pick the zip that this makes.

These menus were checked in December 2026. If they look different, tell the person to look for "skills" in the app's
settings.

Each zip holds one folder, such as `impact-speakers-network-brand`. If that folder is already in the skills folder, it is
an older copy of the same skill: say so, and replace it only after the person agrees. New skills usually load in a new
chat.

## Choice 3: Save the kits on the computer

This link always gives the newest version of all three kits in one zip:

https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/IMPACT-Brand-Kits.zip

**If you can save files on this computer:**

1. Use the place they chose. If they didn't choose one, use their Documents folder.
2. Download the zip to a temporary place and unpack it. It holds one folder, named `IMPACT Brand Kits` and a version
   number.
3. If they didn't choose all three brands, take the folders of the other brands out of your unpacked copy, both at the
   top and in `For other AI tools`.
4. Move the `IMPACT Brand Kits` folder to the chosen place. If a folder with the same name is there, stop and ask. Never
   replace or delete an older version, because it can hold their work in `My work`.
5. Read `AGENTS.md` in the new folder and follow it from now on.
6. Offer to install the fonts, and do it only if they say yes.
7. Tell them where the folder is, and that next time they can open or add that folder in their AI app.

If you work in a cloud computer or a sandbox, a file you save there is not on their computer. Save it in a folder they
have shared with you, or use the steps below.

**If you can't save files on this computer, or the download is blocked,** give them these steps:

1. Click this link to download the kits:
   https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/IMPACT-Brand-Kits.zip
2. Open the download and drag the **IMPACT Brand Kits** folder into **Documents**. On a Mac, the folder may already be
   open in **Downloads**.
3. Open **START HERE** in that folder. It shows how to use the folder with an AI app.

Then offer to go on with choice 1 in this chat.

## Finish: show them what they can do now

Check your work before you say it is done: the files open, and each brand they chose is there.

Then send one message with three parts. Many people have never used an AI this way. They don't know when to use the
brand kit, what to give you or what they get back, and they won't know to ask. So include the third part every time,
without being asked. "It's installed, try this prompt" is not enough.

**1. What is ready,** and where anything you saved is.

**2. What they still have to do,** if anything.

**3. What they can do now.** Use this text and fit it to their brand:

> **What you can do now**
>
> **Check something against the brand.** Use this before something goes live, when a designer or developer says it's
> done, or when you review a flyer, slides, an email or a post. Give me a web address, a file, a screenshot or the text.
> You get a list of what breaks a brand rule, where it is and how to fix it. I only review it. I don't change the
> original.
>
> `Check [web address] against the [brand] brand. List only the problems, worst first.`
>
> **Make something.** Use this when you need a post, flyer, email, slides or a web page. Tell me what it's for, who will
> see it and the facts to include. You get a draft in the brand's colors, fonts and layout, with a note of anything you
> need to fill in.
>
> `Make a one-page flyer for [brand] about [topic]. Ask me for any facts you need.`
>
> **Write or fix the words.** Use this when you have a draft. Paste the text. You get a corrected version
> and a short list of what changed.
>
> `Fix this text so it follows the [brand] brand, and tell me what you changed: [paste the text]`
>
> **Ask a quick question.** Use this when you need one color, font, size or logo file.
>
> `Which [brand] logo do I use on a white background, and how small can it be?`
>
> **What to give me for a check:** a web address is the most exact, because I can read the real colors, fonts and sizes.
> A web page file, Word file or slides work well too. From a PDF or a screenshot I can check the logo, layout and words,
> but colors, fonts and sizes may be estimates.

Before you send it:

- Put the brand's name in every prompt, so they can copy it as it is. If they chose more than one brand, use one brand in
  the prompts and say that they can swap the name, and the web address in the check prompt.
- In the check prompt, use the brand's own website: https://www.impactmembershipsolutions.com/ for IMS and
  https://impactspeakersnetwork.com/ for ISN. There is no web address on file for IBC, so write "Check this file against
  the IMPACT Business Connect brand. List only the problems, worst first." and tell them to attach the file.
- Offer only what you can really do here. If you can't open web pages, ask for a file or a screenshot. If you get only a
  page's text and not its styles, say that from a web address you can check the words, and that you need a screenshot for
  the design. If you can't make a finished file, say what you give them instead, such as the text and a layout to follow.
- ISN and IBC have no approved voice guide yet. For those two, say that you check names, facts and plain wording, not
  the tone.
- Say how to ask next time:
  - Choice 1: ask in this chat. A new chat needs the first message again.
  - Choice 2: start a new chat and name the brand. With a guide file, add the file to that chat or project first.
  - Choice 3: open or add the kit folder in the AI app, then name the brand.
- End with one question: do they have something you can check or make now? If they do, and this chat hasn't loaded the
  brand's rules yet, read the choice 1 files for that brand before you start.

## Rules that always apply

- Use the real logo files. Never redraw, retype or generate a logo.
- Never mix the files, colors or fonts of two brands. If a request doesn't name the brand, ask.
- Take values from the files, not from memory. If the files don't answer a question, say so. Don't guess.
- When a value is marked as not yet approved, say that when you give it.
- If you can't open a link on this page, say which one, and don't fill the gap with a guess.
