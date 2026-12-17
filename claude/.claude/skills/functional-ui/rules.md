# Functional UI rules

Hard rules. Each one can be checked by looking at the page or the code. Breaking one needs a written reason in the page plan. The reviewer cites them by number.

These rules are about structure: what goes where and what to hide. Colors, fonts and exact sizes come from the project's design system (or the house style), not from here.

## Purpose

1. Every page has a written plan before any code: who uses it and the 1-2 main tasks it exists for.
2. Everything on the main view serves one of those tasks. Anything else moves off it: menu, tab, side panel, settings, or a later step.
3. If a page needs more than 2 main tasks, it is 2 pages.

## Actions

4. One primary button per view: the filled, most prominent style. A dialog counts as its own view.
5. The primary button sits where the user's eye ends: top right of the page header, or bottom right of a form or dialog. Same spot on every page.
6. At most 3 visible buttons in a row or toolbar. The rest go in a "More" (…) menu.
7. Table and list rows show at most 1 inline action. Others go in a row menu (…) or on the row's detail view.
8. Delete and other destructive actions are never the primary button and never sit right next to it. They either ask to confirm or offer undo. Prefer undo.
9. Button labels are a verb plus a thing: "Save home", "Add area". Never "OK", "Submit" or "Yes".

## Hierarchy

A flat page is bad even when it's simple. Every page needs a clear order of importance.

10. Squint test: blur the page (or picture it blurred). One thing stands out first, then 2-4 things, then the rest. If several things tie for first, the page fails.
11. Three levels of importance, no more: main (1 thing), supporting (2-4 things), background (everything else). The page plan gives every element a level.
12. Clear jumps between levels. Neighbouring text sizes differ by at least 1.25x (e.g. 14 and 18, never 14 and 15). Same for weight: regular next to semibold, not medium next to semibold.
13. Fade before you enlarge. Push background items down with a muted color or smaller size before making the main item bigger. At most 4 text sizes on a page.
14. One page title (h1). At most 3 heading levels on a page.
15. Group and label. Related items sit together under a short label. A group holds 3-7 items; more means splitting it or adding subgroups. Never a loose list of more than 7 things.
16. Space shows rank. The gap between sections is at least twice the gap between groups, which is at least twice the gap inside a group. Only use the design system's spacing steps.
17. Reading order is importance order. The most important thing sits top-left (or top-center on single-purpose screens), and things get less important as the eye moves down and right.
18. Each section makes one point, using the same stack: an optional small label, a heading, at most 2 lines of text, then at most one action. This is the pattern good marketing pages repeat; use it for app sections too.

## Layout

19. Cards only for separate things (a home, a project). No cards inside cards. Don't wrap a whole page in a card.
20. Line content up on one left edge. Center text only in empty states and single-purpose screens like sign-in.
21. Nav and toolbars show at most 7 items. More than that means grouping or a "More" menu.

## Showing and hiding

22. Pick the lightest container that works:
    - Tooltip: a label or short hint only. Never information the user needs.
    - Popover: a few quick options tied to one control.
    - Side panel: details or editing while keeping the list in view.
    - Dialog: only when the user must stop and decide, or a short focused task.
    - New page: anything long, or that someone would want to link to.
23. No dialog on page load. No dialog opened from inside another dialog.
24. Advanced or rarely used settings start collapsed ("Advanced", "More options").

## Forms

25. One column. Labels above fields. Related fields sit together under a short heading.
26. Ask only for what this task needs. Fill in sensible defaults.
27. Errors appear next to the field, say how to fix it, and show when the user leaves the field, not while they type.
28. The submit button names what happens ("Create listing"), and is disabled only while saving, never as the only sign something is wrong.

## Data

29. Tables show at most 6 columns by default. Others are available through a column picker or the row's detail view.
30. Numbers are right-aligned with same-width digits. Units go in the column header, not in every cell.
31. Search plus at most 3 common filters stay visible. Other filters go in a "Filters" popover. Active filters are always visible and removable.

## States and feedback

32. Every list, table or data view has a designed empty state (with the next action), a loading state, and an error state (with a way to retry).
33. Every action shows feedback right away: a spinner, the change appearing, or a short toast. Never a blocking alert for success.

## Words and color

34. No paragraphs explaining how to use a functional screen. If it needs explaining, change the design.
35. Color means something: status, the primary action, the current location. One accent color. Color is never the only signal; pair it with text or an icon.
36. The user always knows where they are: the current nav item is marked, and the page title matches its nav label.
