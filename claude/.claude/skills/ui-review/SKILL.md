---
name: ui-review
description: Adversarial design review of a UI page or component. Spawns a separate agent that hasn't seen how the page was built, and has it hunt for clutter, wrong component choices and broken functional-UI rules. Use after building or changing any screen, at the end of the functional-ui skill, or when the user says "review the UI" or "design review".
---

# UI review

A second agent reviews the page cold. It gets the page and the user's goal, not your reasoning, so it can't just agree with you. Someone grading their own work goes easy on it; that's why this is a separate agent.

Always review what was built. When redesigning, an early review of the old page is useful, but the review that counts is of the new page's screenshots.

## 1. Gather what the reviewer needs

- **Files:** the page and the components it uses, as paths.
- **The goal:** who uses the page and its 1-2 main tasks, copied from the page plan. Don't include the rest of the plan (the placement table, component reasons or "rules broken" notes). The reviewer should reach its own view first.
- **Screenshots, if the app can run:** take them of the page at desktop width (1440px) and narrow width (390px), plus empty and error states if you can reach them. Use the project's own tools (Playwright, Storybook) if it has them. Otherwise use headless Chrome:
  ```sh
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
    --window-size=1440,900 --virtual-time-budget=5000 --screenshot=/tmp/ui-review-desktop.png <url>
  ```
  If no screenshots are possible, say so in the brief. The review then works from code only, which misses spacing and layout problems.
- **Rules:** `~/.claude/skills/functional-ui/rules.md`.
- **Catalog:** the project's `.claude/ui-catalog.md`, if there is one.
- **Findings file:** where the reviewer's report gets saved, `.claude/ui-review/<page>-round<N>.md` in the project.

## 2. Spawn the reviewer

Use the Agent tool with a fresh agent (not a fork, which would inherit your reasoning). Send this brief, filled in:

```
You are a senior product designer reviewing a screen someone else built. Your job is to find what's wrong, not to approve it. Assume it is too cluttered until you've shown otherwise.

Page: <files>
Screenshots: <paths, or "none: review from code only">
Users and main tasks: <from the plan>
Rules: read <rules path>. Cite them by number.
Component catalog: <catalog path, or "none">

Do this in order:
1. Before reading the code closely, look at the screenshots and write down what you would keep visible, put one click away, or move to a later step, given the main tasks. Do this on your own, before judging what was built.
2. Removal test. Go through every element visible in the screenshots, one by one, and ask: which main task does it serve? If it were removed, could the user still do the main tasks? If yes, it's a finding: cut it, or move it one click away if it's needed now and then. Count repeated elements across the whole page (the same button on every row or section) and treat the repeats as one finding.
3. Check hierarchy (rules 10-18). Do the squint test: name the one thing that stands out first, then the 2-4 next. If nothing stands out, or several things tie, that is a must-fix. Point out flat areas, and empty gaps that throw off the balance.
4. Check every other rule in the rules file. Count things: primary buttons per view, buttons per row, text sizes, table columns, nav items, items per group. Report the counts.
5. Anything that encodes meaning (colors, dots, icons, badges): would a first-time user understand it without hovering? If not, it's a finding.
6. For every component used, check the catalog for a quieter or better-fitting option. Name it.
7. Name the 3 things a good designer would cut or hide first.

Report each finding as:
- severity: must-fix (breaks a rule or blocks a main task) | should-fix | nit
- kind: design (layout, components, wording) | behavior (changes how the app works: new steps, new data, server changes)
- rule: number, or "judgment"
- where: file:line, or the area of the screenshot
- problem: one sentence
- fix: one sentence, naming the component or placement to use

Don't pad. If something is fine, leave it out. Don't fix the code yourself.
```

## 3. Act on the findings

- Save the report to the findings file as soon as it arrives, so it survives a cleared conversation.
- Fix every design must-fix.
- For each design should-fix, fix it or give a one-line reason not to.
- Behavior findings go to the user as questions. Don't build them as part of a design pass.
- Take new screenshots and look at them yourself before showing anyone.
- Show the user the findings and what you did with each, in a short list.
- If the fixes changed the layout, run one more round on the new screenshots. Stop after 2 rounds and let the user decide on anything still disputed.
