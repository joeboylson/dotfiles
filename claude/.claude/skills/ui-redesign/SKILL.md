---
name: ui-redesign
description: Redesign several pages of an app at once, in three layers - list what every page does, sort the pages into families that do the same job, then redesign one family at a time around a shared shape. Use when the user asks to redesign a section, an admin portal, or "all these pages", or when more than two pages are in scope. Builds on the functional-ui and ui-review skills.
---

# UI redesign (several pages)

People learn a layout once. Pages that do the same job should look and work the same, so the second and third need no learning. Pages that do different jobs should not be forced to match. This skill finds which is which before anything is redesigned, so separate agents don't build three versions of the same page.

Three layers, in order. Each one finishes before the next starts.

## Before starting

- Do step 1 of the `functional-ui` skill (the component catalog, `.claude/ui-catalog.md`).
- Take "before" screenshots of every page in scope, desktop (1440px) and phone (390px), using the project's own tools if it has them. Check each shot shows the page it's named after.
- Tell the user the pages in scope and the plan for layer 1 (how many scouts, which pages each covers). Wait for their go-ahead before spawning agents.

## Layer 1: List what each page does

Spawn one scout per area of the app (a few related pages each), in parallel. Scouts describe; they don't judge, group or redesign. Each returns, per page:

- **Object:** what the page is about ("a prayer", "an account", "a season").
- **Kind of object:** a document with parts, a flat record, a setting, a log or report.
- **Main task:** a verb phrase ("find and edit", "check and publish", "grant access", "watch").
- **Actions:** every action, as a list (search, filter, add, reorder, publish, delete, upload...).
- **Zones:** what the page is split into (list, toolbar, editor, preview, side panel).
- **Only here:** anything no other page likely has (a book scan beside the text, a chart).

Save the combined list to `.claude/ui-families.md` under `## Pages`.

## Layer 2: Sort into families, then try to break them

1. **Propose families.** Two pages are one family only if all three hold:
   - the same main task,
   - the same kind of object,
   - at least 3 actions in common.
   A shared look, or a list on the left, isn't enough. A list of documents you edit and a list of accounts you grant access to are different families even though both are lists. A family needs 2 or more pages; a page that fits none stays on its own.
2. **Name each family's shape** from `functional-ui/shapes.md`, matched on intent, and write down:
   - the zones every member has,
   - where each common action sits and its exact wording (Publish top right, Add at the top of the list, Delete in the "…" menu),
   - what each member adds on its own.
3. **Try to break it.** Spawn one fresh agent per family, given only the page list and the proposed family, whose only job is to argue the grouping is wrong:
   - "These pages only look alike; their jobs differ."
   - "This member needs so many exceptions the shared frame stops helping."
   - "This page was left out but does the same job."
   Keep a family only if it survives. Split or drop the rest.
4. Save the families to `.claude/ui-families.md` under `## Families`, and show the user the list (family, members, shape, one line on why). Wait for their go-ahead.

## Layer 3: Redesign one family at a time

For each family:

1. **Plan the shared frame first.** Use steps 2-3 of `functional-ui` for the family as a whole: its main tasks, the placement table and component choices for the shared zones and common actions.
2. **Build the shared part once**, as one layout component (for example `ContentEditorPage`) that the members fill in. One agent owns it. Members only add what's theirs.
3. **Fit each member** to the frame. If a member fights the frame, stop and say so; it may not belong in the family.
4. **Pages on their own** get the normal `functional-ui` steps 2-4, but reuse the family components where the same job appears (the same row menu, the same empty state, the same search).
5. **Review** with the `ui-review` skill, one brief per family covering all its members, with their screenshots side by side. Add this step to the reviewer's brief:
   ```
   8. Family check. These pages are one family: <members>, described in <families file>. Compare them side by side. Common actions (add, search, publish, delete, reorder) must sit in the same place, use the same component and the same words on every member. Each difference is a finding, unless it comes from something only that member has. Also flag the opposite: a member forced into the shared frame that doesn't do the family's job.
   ```
6. Fix, retake screenshots, run round 2, as `ui-review` says.

## Rules that hold throughout

- Design only. Changes to how the app works (new steps, new confirms, undo that needs the server, new data) go to the user as questions, collected in one list at the end.
- When agents work in parallel, each owns a set of files. Shared parts have exactly one owner.
- Finish by showing before/after pairs, page by page, the open questions, and any family that was split or dropped and why.
- If a family's frame works well, add it to `functional-ui/shapes.md` with "Seen in: <project>".
