# IMPACT brand kits: instructions for AI agents

You are here because someone asked you to read this page and follow it. They want you to use the approved IMPACT brand
kits. The purpose is to train their AI, so that every future conversation knows the brands, not only this one. This page
tells you what to ask them, what to do, and what to tell them if there is a step you can't do.

They may not be technical. Use plain words. Do every step you can yourself, and give them clicks, not terminal commands.
Save or install something only after they answer the two questions in step 1.

## The three brands

| Brand | Short name | Folder and link name |
|---|---|---|
| IMPACT Membership Solutions, the parent brand | IMS | `impact-membership-solutions` |
| IMPACT Speakers Network | ISN | `impact-speakers-network` |
| IMPACT Business Connect | IBC | `impact-business-connect` |

## Step 1: Ask two questions

First work out what you can do here: read web pages, save files on this person's computer, install skills. Then send
this message and wait for the answer:

> I'll train your AI on the IMPACT brand kits, so future conversations know the brands too. Two questions:
>
> **1. Which kits?** Install all three, or select from these:
> - IMPACT Membership Solutions
> - IMPACT Speakers Network
> - IMPACT Business Connect
>
> **2. Do you want the full kits installed on this computer, or mapped remotely for reference?**
> - **Installed on this computer:** every logo, icon, font and brand guide is saved here. All three are about 40 MB. I'll
>   use your Documents folder unless you name another place.
> - **Mapped remotely:** your AI learns the brand rules and where each file is online. If you choose this, you may need to
>   download individual files as you need them in future conversations.

- Ask only these two. Skip one they have already answered. Don't offer to use the brand in this chat only, and don't ask
  whether they want the skills: both answers to question 2 include them.
- Never pick a brand for them. "All", "everything" or "the kits" means all three.
- If they answer only one question, ask the other one again. "Install all" answers question 1 only.
- If they came with a real request, such as "what is the IMS gold?", do that first and ask afterwards.
- If you can't save files on their computer, ask the same questions, and say that you will give them links to click.

Then do step 2 for every brand they chose, and the part of step 3 that matches their second answer.

## Step 2: Add the skill for every brand they chose

A skill holds one brand's rules, main logos, icons and fonts, and it knows where the rest of the kit is. Each brand has
its own skill, so all three brands means three skills. These links always give the newest version:

| Brand | Skill (zip) | Guide (one text file, no logos) |
|---|---|---|
| IMS | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-membership-solutions-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-membership-solutions-guide.md |
| ISN | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-speakers-network-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-speakers-network-guide.md |
| IBC | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-business-connect-skill.zip | https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/impact-business-connect-guide.md |

Find the app you are running in. Give the person only the steps for that app. If you can't tell which app it is, give the
steps for the Claude app, ChatGPT and other apps, each under its own name.

| App | What to do |
|---|---|
| Claude Code | Do it yourself: unzip each skill into `~/.claude/skills/`. |
| Codex | Do it yourself: unzip each skill into `~/.agents/skills/`. |
| Another agent that loads skills from a folder | Do it yourself: unzip each skill into that agent's skills folder. |
| Claude app or website | The person does this. Click the skill link to download it, and don't open the zip. Turn on code execution in **Settings > Capabilities**. Open **Plugins**, choose **Add**, then **Upload plugin**, and pick the zip. If the sidebar has **Customize** instead: **Customize > Skills > + > Create skill > Upload a skill**. |
| ChatGPT Business, Enterprise, Healthcare or Edu | The person does this. Click the skill link to download it, and don't open the zip. Open **Plugins**, then **Skills**, choose **Add**, then **Upload from your computer**, and pick the zip. A workspace admin may have to allow it first. |
| ChatGPT on other plans, Gemini, Copilot and others | The person does this. Click the guide link to download it, then add that file to a project, so every chat in that project knows the brand. If the app has no projects, say that they have to attach the file to each new chat. Add the logo as well when the work needs one. |

If a Mac shows a folder in **Downloads** instead of a zip, Safari has already opened the zip. Tell the person to
right-click that folder, choose **Compress**, and pick the zip that this makes.

These menus were checked in December 2026. If they look different, tell the person to look for "skills" in the app's
settings.

If you install the skills yourself:

- Each zip holds one folder, such as `impact-speakers-network-brand`. Put that whole folder in the skills folder.
- If that folder is already there, it is an older copy of the same skill. Move the old one to the Trash, or to a backup
  folder outside the skills folder, then add the new one. If the old one has a `kit-location.txt` and the kit is still at
  that place, copy that file into the new one. Tell the person that you updated it and where the old one is. Leave every
  other skill alone.
- Check that there is a `SKILL.md` in the folder of each brand they chose. If one is missing, fix that before you go on.
- If you work in a cloud computer or a sandbox, a skill you save there can disappear when the session ends. Save it in the
  app's own settings with the steps in the table instead.
- New skills usually load in a new chat. For the rest of this chat, read the `SKILL.md` files you installed.

## Step 3: Put the full kits in place

### If they chose "installed on this computer"

This link always gives the newest version of all three kits in one zip:

https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/IMPACT-Brand-Kits.zip

**If you can save files on this computer:**

1. Use the place they named, or their Documents folder.
2. Download the zip to a temporary place and unpack it. It holds one folder, named `IMPACT Brand Kits` and a version
   number.
3. If they didn't choose all three brands, take the folders of the other brands out of your unpacked copy, both at the
   top and in `For other AI tools`.
4. Move the `IMPACT Brand Kits` folder to the chosen place. If a folder with the same name is there, use it: add only the
   brand folders it doesn't have, and change nothing else in it. Never replace or delete an older version, because it can
   hold their work in `My work`.
5. Tell each skill where its kit is. In each skill folder you installed, save a text file named `kit-location.txt` with
   one line: the full path of that brand's folder, such as
   `/Users/name/Documents/IMPACT Brand Kits 1.6.0/impact-speakers-network`. Future conversations use it to find the files.
   Tell the person to let you know if they move or rename the kit folder, so you can update it. If they uploaded the
   skill themselves, tell them to open or add the kit folder in the app when a task needs a file from it.
6. When you make something for them, follow `AGENTS.md` in the new folder.

If you work in a cloud computer or a sandbox, a file you save there is not on their computer. Save it in a folder they
have shared with you, or use the steps below.

**If you can't save files on this computer, or the download is blocked,** give them these steps:

1. Click this link to download the kits:
   https://github.com/memberminderpro/IMPACT-brand-kits/releases/latest/download/IMPACT-Brand-Kits.zip
2. Open the download and drag the **IMPACT Brand Kits** folder into **Documents**. On a Mac, the folder may already be
   open in **Downloads**.
3. Open **START HERE** in that folder. It shows how to use the folder with an AI app.

### If they chose "mapped remotely"

There is nothing more to install. Each skill already has the online address of its kit.

Remind them in your closing message: the full kits are not installed on this computer, so in a future conversation they
may need to download individual files as they need them, such as a print logo or the brand guide PDF. If you found a kit
from an earlier install, say where it is instead. All the files are at
https://github.com/memberminderpro/IMPACT-brand-kits.

## Where the files are online

Use these when a file is not on the computer, or when this chat has no skill loaded yet.

| Brand | Rules | Brand file | Exact values |
|---|---|---|---|
| IMS | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/brand.tokens.json |
| ISN | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.tokens.json |
| IBC | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/ai-skill/SKILL.md | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/brand.yaml | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/brand.tokens.json |

- Read the full text. If your web tool gives you a summary, get the file another way, because a summary loses exact
  values.
- File paths in the rules start from the brand's folder, not from `ai-skill`. For example, `brand.yaml` in the ISN rules
  is https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/brand.yaml.
- To make something with the logo in it, you need the real file. Get it from the brand's folder with the path in the
  rules. If you can't, give the person the link so they can save the picture and add it:

| Brand | Logo for a dark background | Logo for a light background |
|---|---|---|
| IMS | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ims-logos/A-one-line/png/ims-lockup-one-line-on-dark@4x.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-membership-solutions/ims-logos/A-one-line/png/ims-lockup-one-line-on-light@4x.png |
| ISN | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/png/lockup/isn-lockup-on-dark-1600w.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-speakers-network/png/lockup/isn-lockup-on-light-1600w.png |
| IBC | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/png/lockup/ibc-lockup-on-dark-1600w.png | https://raw.githubusercontent.com/memberminderpro/IMPACT-brand-kits/main/impact-business-connect/png/lockup/ibc-lockup-on-light-1600w.png |

## Finish: show them what they can do now

Check your work before you say it is done: the files open, and the skill of each brand they chose is there.

Then send one message with three parts. Many people have never used an AI this way. They don't know when to use the
brand kit, what to give you or what they get back, and they won't know to ask. So include the third part every time,
without being asked. "It's installed, try this prompt" is not enough.

**1. What is ready.** Name every brand you installed, and every brand you didn't. Say where the full kits are: the folder
on this computer, or online with the reminder from step 3.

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
- Say how to ask next time: start a new chat and name the brand. With a guide file, add the file to that chat or project
  first.
- End with one question: do they have something you can check or make now? If they do, and this chat hasn't loaded the
  brand's rules yet, read that brand's files under "Where the files are online" before you start.

## Rules that always apply

- Use the real logo files. Never redraw, retype or generate a logo.
- Never mix the files, colors or fonts of two brands. If a request doesn't name the brand, ask.
- Take values from the files, not from memory. If the files don't answer a question, say so. Don't guess.
- When a value is marked as not yet approved, say that when you give it.
- If you can't open a link on this page, say which one, and don't fill the gap with a guess.
