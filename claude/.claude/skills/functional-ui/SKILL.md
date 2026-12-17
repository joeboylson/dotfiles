---
name: functional-ui
description: Plan and build functional UI (app screens, dashboards, forms, settings) the way a designer would. Use before writing any page or component a person will use. Finds the project's design system and its full component list, then plans the page around 1-2 main tasks before writing code.
---

# Functional UI

The hard rules are in `rules.md` next to this file. Read them before step 2. Cite them by number in the plan.

## Step 1: Find the design system and everything it offers

Before choosing any component, learn what the project's library can do. Never pick from memory.

### 1-0. Check for a saved catalog first

The catalog lives in the project at `.claude/ui-catalog.md`. If it exists, read its header and reuse it as long as all of these hold:

- `Built` is less than 7 days ago.
- `Library` and `Version` still match the project (`package.json`, or `components.json` for shadcn).
- `Installed` still matches what's in the project's components folder.

If all hold, skip to step 2. If any fails, or the file is missing, do 1a-1d and rewrite the file.

### 1a. Find which library the project uses

Look in this order and stop at the first clear answer:

- `components.json` in the project root means shadcn/ui.
- `package.json` dependencies. Common ones:
  - `@mui/material` (MUI), `@mantine/core` (Mantine), `@chakra-ui/react` (Chakra), `antd` (Ant Design)
  - `react-aria-components` or `@adobe/react-spectrum` (React Aria / Spectrum), `@radix-ui/themes` (Radix Themes)
  - `daisyui`, `flowbite`, `@headlessui/react`, `primereact`, `vuetify`, `element-plus`, `bootstrap`
  - `@primer/react` (GitHub Primer), `@carbon/react` (IBM Carbon), `@shopify/polaris`
- A local `components/ui/` or design-system folder with no outside library means a home-made system. Its folder is the component list.
- If none is found, ask the user which library to use. Don't add one on your own.

### 1b. Look for a skill for that library

- Check skills already installed: `.claude/skills/` in the project and `~/.claude/skills/`. If one matches, load it and follow it.
- Check the library's docs for a "Skills", "AI" or "LLMs" page. Example: shadcn has one at https://ui.shadcn.com/docs/skills.
- Search the skills directory at https://skills.sh for the library's name.
- If you find one that isn't installed, tell the user what it is and who publishes it, and ask before installing. Never install a skill without asking.
- Vendor skills mostly cover how to use the library correctly (install commands, theming, APIs). They usually say little about which component fits or how to lay out a page. Use them for that, and this skill for the design decisions.

### 1c. Get the full component list

Try these in order and use the first that works:

1. The library's MCP server or command-line tool, if the project has it (for shadcn: `shadcn search`, `shadcn docs`, `shadcn info --json`).
2. The library's `llms.txt`: a plain-text index of every component with a one-line description. Usually at `<docs site>/llms.txt`. Known to exist:
   - shadcn/ui: https://ui.shadcn.com/llms.txt
   - MUI: https://mui.com/material-ui/llms.txt
   - Mantine: https://mantine.dev/llms.txt
   - Chakra: https://chakra-ui.com/llms.txt
   - Ant Design: https://ant.design/llms.txt
   - React Aria / Spectrum: https://react-spectrum.adobe.com/llms.txt
   - daisyUI: https://daisyui.com/llms.txt
3. The docs site's component index page.
4. The library's exports in `node_modules/<package>` or the local components folder.

Also note what's already installed in the project (for shadcn, the files in `components/ui/`). Prefer installed components, but don't let them limit the choice: the best fit may need adding.

### 1d. Save the catalog

Write `.claude/ui-catalog.md`, grouped by job, not alphabetically. Example groups: pick one, pick many, enter text, show status, show details, confirm, navigate, show data. Every component goes in at least one group, and can go in several. This file is what step 3 chooses from.

Use this layout:

```markdown
# UI catalog

Built: 2026-12-15
Library: shadcn/ui
Version: <version from package.json, or components.json style/base>
Source: https://ui.shadcn.com/llms.txt
Skill: shadcn/ui (installed) | none found
Installed: button, card, dialog, input, select, table

## Notes

<the user's notes and preferences, e.g. "prefer tabs over dialogs">

## Pick one

- Radio Group (installed): few options, all visible
- Toggle Group: 2-5 short options in a row
- Select: 5-15 options
- Combobox: 15+ options, searchable

## Show status

- ...
```

On a rebuild, keep the `## Notes` section exactly as it was. Those are the user's, not yours.

If no full list could be found, say so plainly, and put the source you fell back on in `Source`.

## Step 2: Plan the page around its main tasks

Write the plan and show it to the user before writing code. Keep it short. Use this layout:

```markdown
## Page plan: <page name>

User: <who, in a few words>
Main tasks: 1. <task>  2. <task, optional>
Primary button: <label>

| Element | Serves task | Level | Group | Where it goes |
| --- | --- | --- | --- | --- |
| Search homes | 1 | Main | Find | Visible |
| Price filter | 1 | Supporting | Find | Visible |
| Export CSV | none | Background | Actions | More menu |
| Edit home | 2 | Supporting | Home | Side panel |

Rules broken: <rule number and reason, or "none">
```

How to sort each element:

- **Visible:** needed every visit to do a main task.
- **One click away** (menu, tab, popover, side panel): used sometimes, or only for one item.
- **Later** (dialog, next step, separate page, settings): rare, risky, or long.

Level is main (exactly 1 element on the page), supporting (2-4) or background (the rest); see rules 10-18. Group is the labeled group it sits in (rule 15).

When in doubt, hide it. Moving something out later is easy; un-cluttering a page is hard.

## Step 2b: Pick a shape by intent

Read `shapes.md` next to this file. Shapes are guidance, not templates.

1. Match on **intent**, not looks: which shape's intent describes what this page's user is doing? ("Comparing many similar options", "deciding on one thing, then acting".)
2. Check its **Breaks when** list against this page. If none apply, use its sketch as the starting layout and fill its zones with the elements from the plan. Use section shapes for the blocks inside.
3. Look at the shape done well. Its **Examples** line lists marked-up screens, as `<app>/notes.md (<title>)`, under `~/@/1_Projects/ui-design/examples/products/`. Open one or two, picking the ones closest to this page (page-shape examples come first in the list). Read the section headed with that title: it names what's main, supporting and background on that screen, with rule numbers, and any weak spots to avoid. If the layout is still unclear, view the `markup-*.png` image it names.
4. Add a line to the plan: `Shape: Search, then compare (Breaks when: none apply)`.

**If no shape fits cleanly, treat it as a reason to think harder, not to force it:**

1. Name what doesn't fit and why ("two jobs are equally important", "items aren't alike").
2. Sketch 2-3 different ways around it, in plain text, each with its zones marked main, supporting and background. Try: combining two shapes, splitting into two pages or steps, changing what's main, or moving a job into a side panel.
3. Pick one and say why in one line, or show the user the options if it's a real tradeoff.
4. Add the plan line: `Shape: none fit (<why>). Chose: <option>`.

If the new layout works well once built, add it to `shapes.md` as a new shape, with "Seen in: <project>".

## Step 3: Choose components

For each element in the plan:

1. Name its job in plain words ("pick one of 4 sort orders").
2. List every component in `.claude/ui-catalog.md` that could do that job.
3. Pick the quietest one that works: fewest clicks to use, least space, least visual weight.
4. Add the choice to the plan's table: `Radio Group (not Select: only 4 options)`.

If two candidates are close, prefer the one already installed or already used elsewhere in the app. The same job gets the same component everywhere.

## Step 4: Build, then check

1. Build the page from the plan. Don't add elements that aren't in it. If one is needed, add it to the plan first.
2. Self-check by counting on the finished page:
   - primary buttons per view (rule 4: must be 1)
   - buttons in any row (rule 6: at most 3)
   - text sizes (rule 13: at most 4), and that neighbouring sizes differ by 1.25x or more (rule 12)
   - table columns (rule 29: at most 6)
   - nav or toolbar items (rule 21: at most 7)
   - items per group (rule 15: 3-7, each group labeled)
   - empty, loading and error states present (rule 32)
   - squint test (rule 10): exactly one thing stands out first
3. Removal test. Take a screenshot of the built page (desktop and phone) and look at it, not the code. For every element on screen, ask:
   - Which main task does it serve?
   - If it were gone, could the user still do the 2-3 main tasks? If yes, cut it, or move it one click away if people need it now and then.
   - Is it repeated (on every row, every section)? Count repeats across the whole page, not per row. Five copies of a fine button can still be clutter.
4. Everything new must earn its place. Anything you introduced that wasn't there before (a color code, an icon set, a component, a behavior) needs a reason in the plan, and:
   - A new color or icon code must explain itself, or come with a key. Nobody knows that yellow means breakfast.
   - After using a component for the first time here, check the screenshot for side effects (e.g. an empty disabled button graying out its whole input group).
   - Changes to how the app works, not just how it looks (new steps, undo that needs the server, new data) go to the user first. Don't slip them into a redesign.
5. Fix anything over the limits.
6. Run the `ui-review` skill on the built page. Fix what it finds, or answer each finding with a reason.
