# Shapes

Layouts that keep working, pulled from the marked-up examples in `examples/products/`. A shape is guidance, not a template: match on **intent** first, then use the sketch as a starting point.

Two sizes:
- **Page shapes:** how a whole screen splits up.
- **Section shapes:** how one block inside a page is built.

Each shape has:
- **Intent:** the situation it serves.
- **Why it works.**
- **Sketch:** zones marked `[MAIN]`, `[SUP]` (supporting) and `[BG]` (background).
- **Breaks when:** signs the content doesn't fit.
- **Seen in:** the examples it came from.
- **Examples:** the marked-up screens that use it, as `<app>/notes.md (<title>)` under `examples/products/`. Written by `scripts/markup/index_shapes.py`; don't edit by hand.

Shapes get added as more examples are marked up. If a new layout works well on a real page, add it here with "Seen in: <project>".

---

## Page shapes

### Decide, then act

**Intent:** the user looks at one thing closely, then takes one action on it (book, buy, sign up).
**Why it works:** looking and acting are split into two columns, so the action is always in view but never in the way. The action box holds everything needed to act, and nothing else.

```
[BG] header: search collapsed, account as icons
[SUP] title ..................................... [BG] share · save
[MAIN] big visual (photos, preview) ....................... [BG] "show all"
┌──────────────────────────────┐   ┌─────────────────────┐
│ [SUP] summary heading         │   │ [SUP] action heading │
│       grey detail line        │   │ fields, joined       │
│ [SUP] proof box (rating etc.) │   │ [MAIN] one button    │
│ more details ↓                │   └─────────────────────┘
└──────────────────────────────┘      (stays in view on scroll)
```

**Breaks when:** there is more than one main action; the thing has no strong visual; the action needs many steps (then use a step-by-step flow instead).
**Seen in:** Airbnb listing, Allbirds product page, IKEA product page.
**Examples:** `airbnb/notes.md` (Airbnb: listing page); `allbirds/notes.md` (Allbirds: product page, size picked); `ikea/notes.md` (IKEA: product page)

### Search, then compare

**Intent:** the user has a query and needs to compare many similar options to pick one.
**Why it works:** the search stays editable on the page, a few views (tabs) answer the big questions, and rows of equal height line facts up in columns so the eye compares down each column.

```
[BG] small settings (trip type, count)
[SUP] search fields, big and editable
[BG] filters: 3 common + "All filters"
[SUP] tabs: the 2-3 ways to rank (Best · Cheapest)
[SUP] group label: "Top results"
[MAIN] rows ─ bold fact / grey line │ fact │ fact │ price │ [BG] expand ▸
[SUP] group label: "Other results"
       rows, same layout
```

**Breaks when:** the options aren't alike (different fields per item); there are only a few options (use cards); the user browses without a query (use a gallery or shelves).
**Seen in:** Google Flights results, Sentry issues list (dense: 8 columns), GitHub search with no results (the empty state keeps filters and sort in place).
**Examples:** `github-states/notes.md` (GitHub: search with no results); `google-flights/notes.md` (Google Flights: search results); `sentry/notes.md` (Sentry: issues list)

### Panel beside a map

**Intent:** the user explores things that live in space (places, homes, routes), picks one, and acts on it.
**Why it works:** the panel leads: the item's name is the main thing, and the map supports it with the "where". The picked item is the only strong color on the map, so the eye can jump between the two. Picking on either side updates the other. In a narrow panel, thin lines split sections better than big gaps.

```
┌ [BG] rail ┐┌ panel (narrow) ─────────┐┌ [SUP] map ────────────────┐
│ icons     ││ search                  ││                           │
│           ││ [MAIN] name / grey lines││        ● picked item      │
│           ││ [SUP] tabs              ││   (the only strong color) │
│           ││ [MAIN] action row       ││                           │
│           ││ ── facts ──             ││                           │
│           ││ [BG] edit / help, last  ││                           │
└───────────┘└─────────────────────────┘└───────────────────────────┘
```

**Breaks when:** location doesn't matter to the decision (use a list); the user needs to compare many items side by side (use Search, then compare, with the map as a toggle).
**Seen in:** Google Maps place details.
**Examples:** `google-maps/notes.md` (Google Maps: place details)

### Header, then its contents

**Intent:** the user opens one collection (album, playlist, folder, project) to act on all of it at once, or to pick one item inside.
**Why it works:** a header says what the collection is (name biggest, one grey line of facts), one row of actions acts on the whole thing, and the items below are plain, same-height rows. The header's color or space flows into the list, so they read as one thing, not two sections.

```
┌ [BG] sidebar ┐┌ panel ─────────────────────────────────────┐
│ library /    ││ [SUP] picture   [BG] small type label      │
│ nav          ││                 [MAIN] name, very big      │
│              ││                 [SUP] grey facts line      │
│              ││ [MAIN] ● play/open  [BG] ○ ○ …   [BG] view │
│              ││ ── column labels ──                        │
│ [BG] legal,  ││ rows: # │ bold title / grey line │ number  │
│ last         ││                                            │
└──────────────┘└────────────────────────────────────────────┘
```

**Breaks when:** the items aren't alike (use sections instead of rows); there's no action on the whole collection (drop the action row, and the name can shrink); items need comparing on many fields (use Search, then compare).
**Seen in:** Spotify album page, Mercury accounts (title, tabs, one big total, then account rows), Asana project list, Things project.
**Examples:** `asana/notes.md` (Asana: project list); `mercury/notes.md` (Mercury: accounts overview); `spotify/notes.md` (Spotify: album page); `things/notes.md` (Things: project with headings)

### Numbers at a glance

**Intent:** the user checks how things are going and spots what changed, then digs into one number.
**Why it works:** one big number sits top left where reading starts, so the answer comes first. Every card is built the same way, so the eye learns the pattern once. One filter bar above the grid changes all of it.

```
[SUP] grey path / bold page name .......... [BG] share · … [MAIN] add
[BG] filters: date range · add filter ............ [BG] last updated
┌ card ─────────┐┌ card ─────────┐┌ card ──────────┐
│ [MAIN] 39,727 ││ chart         ││ chart          │
│ grey change   ││               ││                │
└───────────────┘└───────────────┘└────────────────┘
┌ card (wide) ──────────────────┐┌ card ──────────┐
```

**Breaks when:** every number matters equally (pick the one to lead, or it's a report, not a dashboard); charts are all solid bright fills (they drown the big number, so use lighter fills); there are more than about 9 cards (split into tabs or pages).
**Seen in:** PostHog dashboard, Plausible dashboard (number strip drives one soft chart, then a 2x2 grid of tabbed lists).
**Examples:** `plausible/notes.md` (Plausible: one-page dashboard); `posthog/notes.md` (PostHog: dashboard)

### Edit in a table

**Intent:** the user updates the same few values across many items (stock counts, prices, statuses) without opening each one.
**Why it works:** only the editable values are boxes, so they're what you see when you squint; read-only facts stay plain text. Saved views as tabs replace most filtering. No filled button: the work happens in the rows.

```
[SUP] page title ▾ (which set) ................. [BG] export · import
┌ [SUP] tabs: All · view · view · + ......... [BG] search · columns · sort ┐
│ ☐ [SUP] pic + name │ plain fact │ plain fact │ [MAIN] [ box ] │ [ box ] │
│ ☐ ...                                                                    │
└──────────────────────────────────────────────────────────────────────────┘
```

**Breaks when:** each item needs more than 2-3 edits (open a detail view instead); edits need checking before they apply (add a Save bar); there are more than ~6 columns.
**Seen in:** Shopify admin inventory.
**Examples:** `shopify-admin/notes.md` (Shopify admin: inventory table)

### Grouped table

**Intent:** the user sorts many records into groups and needs to see how many fall in each, then works through one group.
**Why it works:** group headers carry the meaning (label, value, count), so rows don't need to repeat it. Nested groups step in instead of adding lines. The active grouping is shown in the toolbar so the user knows why the table looks this way.

```
[BG] views list ┐┌ [BG] toolbar: views · hide · filter · [SUP] grouped by ▾ · sort ┐
               ││ [MAIN] LABEL / Value chip ................................. 13 │
               ││    [SUP] LABEL / Value chip .............................. 5   │
               ││       rows, tight, same height                                 │
               ││    [SUP] LABEL / Value chip .............................. 8   │
               ││ [MAIN] LABEL / Value chip ................................. 12 │
               ││ [BG] 25 records                                                │
```

**Breaks when:** grouping goes deeper than 2 levels; columns repeat the group value in every row (hide them while grouped); groups hold one or two rows each (use a plain list).
**Seen in:** Airtable grouped grid. Group bands use the table variant of Headed list.
**Examples:** `airtable/notes.md` (Airtable: grid grouped by two fields)

### List, then detail

**Intent:** the user goes through many items one by one (mail, messages, tickets), opening each to read or act on it.
**Why it works:** panes run left to right from wide to narrow: folders, items, one item. The open item is the only strongly colored row, which ties the list to the reading pane. The reading pane gets the most room because that's where the time goes.

```
┌ [BG] label ──┐┌ [SUP] folder name / grey count ┐┌ [BG] actions (grouped icons) ─────────┐
│  folder      ││ row: bold who / subject / grey ││ [SUP] who · subject · grey details     │
│  [SUP]folder ││ [MAIN] open row (filled color) ││ ─────────                              │
│ [BG] label   ││ row                            ││ body                                   │
│  folder      ││ row                            ││                                        │
└──────────────┘└────────────────────────────────┘└────────────────────────────────────────┘
```

**Breaks when:** the user compares items rather than reading them one at a time (use Search, then compare); the screen is narrow (show the list and the detail one at a time).
**Seen in:** Apple Mail inbox.
**Examples:** `apple-mail-email/notes.md` (Apple Mail: inbox, three panes)

### Settings: menu, then rows

**Intent:** the user comes to change one setting, finds it, and leaves.
**Why it works:** a labeled menu on the left splits settings by who they're for (you, the workspace); the page title repeats the picked menu item. In the pane, each section is a heading and a thin line, then rows that are all built the same way, with every control on one right edge, so you can scan the states.

```
┌ [BG] label: Account ┐┌ [MAIN] page title (= picked item) ──────────────────┐
│  you (name, email)  ││ ─────────────────────────────────────────           │
│  [SUP] picked item  ││ setting row                                 [ctrl] │
│  item               ││ setting row                                 [ctrl] │
│ [BG] label: Wkspace ││              (big gap)                              │
│  item … (3-7 each)  ││ [SUP] section heading                              │
│                     ││ ─────────────────────────────────────────           │
│                     ││ setting row                                 [ctrl] │
└─────────────────────┘└────────────────────────────────────────────────────┘
```

**Breaks when:** a menu group has more than 7 items (split it into smaller labeled groups); a setting needs a form of several fields (give it its own page or dialog).
**Seen in:** Notion notification settings.
**Examples:** `notion-settings/notes.md` (Notion: notification settings)

### Sidebar, then article

**Intent:** the user reads or browses a large set of pages (docs, help, settings) and needs to know where they are in it.
**Why it works:** the sidebar holds the whole map, grouped under caps labels, with the current page marked. The right side is one calm reading column where big gaps split sections. Top tabs pick the area; the sidebar picks the page.

```
[BG] logo ........ [BG] search · ask ............... [BG] account
[SUP] area tabs (current one marked) ..................... [BG] more ▾
┌ sidebar ──────────┐  [MAIN] page title
│ [BG] current page │         one grey line
│ LABEL             │  [BG] page tools, one grey line
│   item            │  ── big gap ──
│   item ›          │  [SUP] section heading / 2-3 lines / [MAIN] one link
│ ───────           │  ── big gap ──
│ LABEL             │  [SUP] section heading / tabs / link cards
│   item            │
│ [BG] locale, last │
└───────────────────┘
```

**Breaks when:** there are only a few pages (drop the sidebar, use a single page); the top has more than 7 area tabs (group them; Stripe has 11); the content is a tool, not reading (use a dashboard or list shape).
**Seen in:** Stripe Docs section overview.
**Examples:** `stripe-docs/notes.md` (Stripe Docs: section overview)

### Time grid

**Intent:** the user sees what's happening across days and hours, finds a free slot, or checks what's next.
**Why it works:** days run across and hours run down, so where an event sits says when it is. One color (red) means "today and now" and nothing else; each calendar gets its own color, matched to its checkbox in the sidebar. The title is the time span, not the app name.

```
┌ [BG] sidebar ────┐┌ [MAIN] Month Year ........ [SUP] Day·Week·Month·Year ... [BG] ‹ Today › ┐
│ [BG] label       ││        Sun  Mon  [SUP] (Wed) ...                                         │
│  ☑ calendar      ││ [BG] all-day strip                                                       │
│  ☑ calendar      ││ 9 ─────[SUP] now line────────────                                        │
│ [BG] label       ││ 10  ▭event  ▭event                                                       │
│  ☑ calendar      ││ 11       ▭event                                                          │
│ [BG] mini month  ││                                                                          │
└──────────────────┘└──────────────────────────────────────────────────────────────────────────┘
```

**Breaks when:** event names matter more than times (columns cut them off; use a list or day view); there are more than about 4 calendars' worth of overlapping events (too many colors to tell apart).
**Seen in:** Apple Calendar week view.
**Examples:** `apple-calendar-calendar/notes.md` (Apple Calendar: week view)

### Tools around a canvas

**Intent:** the user makes or edits one big thing (a design, a document, a map, a diagram) and needs many tools without them crowding the work.
**Why it works:** the work takes the middle and carries all the color; narrow white panels hold structure (left) and the picked thing's settings (right); the tools float over the work at the bottom. One filled button (Share) for the one outward action.

```
┌ [BG] file name ┐┌──────────── canvas ───────────────┐┌ [BG] tabs · zoom   ┐
│ [BG] pages     ││                                   ││ [SUP] section      │
│ [SUP] layers   ││        [MAIN] the work            ││  fields in a grid  │
│  (indented     ││                                   ││ [SUP] section      │
│   tree)        ││     ( [SUP] floating tool pill )  ││ [BG] + empty ones  │
└────────────────┘└───────────────────────────────────┘└────────────────────┘
                                          [MAIN] Share (top right)
```

**Breaks when:** the user mostly reads instead of edits (use a reading layout); there's nothing to pick on the canvas, so the right panel has nothing to show.
**Seen in:** Figma design editor.
**Examples:** `figma/notes.md` (Figma: design editor)

### Conversation with a side thread

**Intent:** the user follows a running conversation and replies, sometimes branching into a side conversation without losing their place.
**Why it works:** the channel name leads; messages stack newest at the bottom right above the one box you type in. Replies hide behind a count and open as a panel beside, with its own box, so the main conversation never moves.

```
┌ [BG] rail ┐┌ [MAIN] # channel ▾ ──────────┐┌ [SUP] Thread    [BG] ⧉ ✕ ┐
│ Home      ││ avatar  Bold name            ││ 3 replies                 │
│ DMs       ││         text                 ││ avatar  Bold name         │
│ Activity  ││         [file card] [😀 4]   ││         text              │
│           ││ avatar  Bold name [BG] TAG   ││                           │
│           ││         [SUP] ◯◯◯ 3 replies  ││                           │
│ [BG] you  ││ [MAIN] [ + Message #channel ➤ ]││ [BG] [ + Message ➤ ]     │
└───────────┘└──────────────────────────────┘└───────────────────────────┘
```

**Breaks when:** messages need actions beyond reply and react (put them on hover); the user needs two threads at once.
**Seen in:** Slack channel with thread.
**Examples:** `slack/notes.md` (Slack: channel with a thread open)

### Chat beside a workspace

**Intent:** the user talks back and forth with someone (or an AI) about a thing that is being made or looked at.
**Why it works:** the conversation keeps a narrow column so lines stay short, with the reply box pinned to the bottom where the next action always is. The thing being made opens in a side panel instead of inside the messages, so the chat stays readable and the work stays in view.

```
[SUP] breadcrumb title ......................... [BG] star · share · ⚙
┌ chat (narrow) ──────────────┐  ┌ [GROUP] side panel ─────────┐
│ [BG] attachment tile        │  │ ← title   [BG] Preview|Code ✕│
│ [SUP] your message (shaded) │  │                             │
│ [MAIN] the answer (plain)   │  │   the work (code, preview)  │
│   [SUP] card → opens panel  │  │                             │
│   [BG] copy · retry · 👍    │  │ [BG] last edited · ⧉ · ⬇    │
│                             │  └─────────────────────────────┘
│ [MAIN] reply box (pinned)   │
│   [BG] model ▾              │
└─────────────────────────────┘
```

**Breaks when:** there's nothing to show beside the chat (drop the panel and center the chat column); the panel needs the full width (let it take over and shrink the chat to a drawer).
**Seen in:** Claude chat with an artifact panel. Compare Conversation with a side thread: there the panel is more talk, here it is the work.
**Examples:** `claude-chat/notes.md` (Claude: chat with a side panel)

### One question per screen

**Intent:** the user sets something up (onboarding, a survey, a multi-step form) by answering one thing at a time.
**Why it works:** only one question is on screen, so there's nothing to compare or skip. A progress bar with no numbers shows how far along you are. The answers are big cards, and one button (Continue) sits alone in a bottom bar, where the eye ends.

```
[BG] ←  [SUP] ███████░░░░░░░░░░░░░░ progress
[SUP] guide or question
              (big gap)
┌ answer ┐ ┌ answer ┐
┌ [MAIN] picked ┐ ┌ answer ┐
┌ answer ┐
──────────────────────────────────────────
                                 [MAIN] CONTINUE
```

**Breaks when:** answers depend on each other and the user needs to see them together (use one form); there are more than about 8 answers (use a list with search); the question disappears after picking (keep it on screen).
**Seen in:** Duolingo onboarding.
**Examples:** `duolingo-flow/notes.md` (Duolingo: one question per screen)

### Shelves to browse

**Intent:** the user has no query and browses to find something to play or open.
**Why it works:** one page title, then labeled rows of same-size items stacked down the page. Each shelf is a small, scannable choice; the big gap between shelves keeps them apart.

```
[BG] logo · nav (3) · search ............... [BG] account
[MAIN] Page title                          ┌ [BG] side column ┐
[SUP] Shelf heading                        │ apps, legal      │
▢ ▢ ▢ ▢ ▢▷   (last one cut off + arrow)    └──────────────────┘
bold name / grey line under each
          (big gap)
[SUP] Shelf heading
▢ ▢ ▢ ▢ ▢▷
```

**Breaks when:** the user has a query (use Search, then compare); items need comparing on facts (use rows); every cover is loud (pick quieter art or let one item lead).
**Seen in:** SoundCloud discover.
**Examples:** `soundcloud/notes.md` (SoundCloud: discover)

### Summary cards over a list

**Intent:** on a phone, the user glances at how things are going, then opens one item from a list.
**Why it works:** one or two colored cards at the top answer "how am I doing?" with one big number each; below, a plain white grouped list is where you act. Color for the summary, white for the list, so the eye reads them in that order.

```
                                        [BG] (…)
┌ [MAIN] colored card ───────────────────────┐
│ Label                                      │
│ 16          [SUP] 27  faded label          │
│ faded label [SUP] 73  faded label          │
└────────────────────────────────────────────┘
┌ [SUP] picture card (map, chart) + 1 count ─┐
└────────────────────────────────────────────┘
[SUP] Grey label ............................ [BG] +
┌ icon  Name ........................ 77  ›  ┐
│ icon  Name ........................ 48  ›  │
│ [BG] trash, last ................... 2  ›  │
└────────────────────────────────────────────┘
```

**Breaks when:** there are more than 2-3 summary cards (they push the list off the screen); the list is the only thing people use (drop the cards or move them to their own tab).
**Seen in:** Apple Journal home (iPhone).
**Examples:** `apple-journal-mobile/notes.md` (Apple Journal (iPhone): home)

### Marketing section run

**Intent:** a long page that makes a few points, one after another, and shows the product for each (home pages, feature pages).
**Why it works:** each section is the same stack: a two-line heading (white claim, grey detail at the same size), then one big picture of the real product. A huge gap before every heading and a much smaller one after it, so sections never blur together.

```
        ── big gap (about 4× the small gap) ──
[MAIN] short claim, white
[SUP]  one line of detail, grey, same size
        ── small gap ──
┌ frame ───────────────────────┬──────────────────┐
│ [BG] tag                     │                  │
│ [SUP] product picture        │ picture (fades)  │
│ [SUP] Name. grey reason  (→) │ Name. reason (→) │
└──────────────────────────────┴──────────────────┘
        ── big gap ──
next section, same stack
```

**Breaks when:** the page is a tool, not a pitch; a section needs more than one heading line plus one detail line (it's two sections); the pictures aren't the real product (then the section has nothing to show).
**Seen in:** Linear home page.
**Examples:** `linear-marketing/notes.md` (Linear: home page section)

---

## Section shapes

### Section stack

**Intent:** introduce one point.
```
[BG] small label (optional)
[SUP] heading
[BG] 1-2 lines of grey text
      one action (optional)
```
**Why it works:** one point per section, read in a fixed order. **Breaks when:** the section needs more than one action, so split it.
**Seen in:** Airbnb ("Entire rental unit" + details), Spotify album header, marketing pages, IKEA "How to get it", Linear home (white heading, grey second line at the same size), Stripe Docs "Get started", Things project header.
**Examples:** `airbnb/notes.md` (Airbnb: listing page); `google-maps/notes.md` (Google Maps: place details); `ikea/notes.md` (IKEA: product page); `linear-marketing/notes.md` (Linear: home page section); `spotify/notes.md` (Spotify: album page); `stripe-docs/notes.md` (Stripe Docs: section overview); `things/notes.md` (Things: project with headings)

### Row: bold fact, grey line

**Intent:** list items the user scans and compares.
```
[SUP] bold main fact      │ fact      │ fact │ [MAIN?] key number
[BG]  grey secondary line │ grey line │      │
```
**Why it works:** the bold line is what you scan; the grey line is there when you need it. Same layout in every row and column. **Breaks when:** items need more than 2 lines each, so use cards or a detail view.
**Seen in:** Google Flights rows, Spotify track list, Sentry issue rows (3 lines: bold name, error, grey where), Mercury accounts, Apple Mail message list (4 lines: bold sender, subject, 2 grey preview lines), SoundCloud captions under covers.
**Examples:** `apple-mail-email/notes.md` (Apple Mail: inbox, three panes); `google-flights/notes.md` (Google Flights: search results); `mercury/notes.md` (Mercury: accounts overview); `sentry/notes.md` (Sentry: issues list); `spotify/notes.md` (Spotify: album page)

### Action card

**Intent:** gather everything needed for one action in one place.
```
┌ [SUP] heading (what this does) ┐
│ fields joined into one block    │
│ [MAIN] one full-width button    │
└─────────────────────────────────┘
```
**Why it works:** nothing else competes inside the box, and the box stands apart from the page. **Breaks when:** the action has optional extras, so move them behind "More options".
**Seen in:** Airbnb booking card, Allbirds buy box (name, price, color, size, one button).
**Examples:** `airbnb/notes.md` (Airbnb: listing page); `allbirds/notes.md` (Allbirds: product page, size picked)

### Proof box

**Intent:** show trust at a glance.
```
┌ badge │ one sentence │ number + label │ number + label ┐
```
**Why it works:** a few big numbers with small labels read in one look. **Breaks when:** there are more than 3 numbers.
**Seen in:** Airbnb rating strip.
**Examples:** `airbnb/notes.md` (Airbnb: listing page)

### Action row

**Intent:** offer a handful of actions on one item, with one clearly first.
```
( [MAIN] filled )  ( pale )  ( pale )  ( pale )  ( pale )
   Directions        Save     Nearby     Send     Share
```
**Why it works:** equal icons with short labels read as one set; only one is filled, so the order is obvious. **Breaks when:** there are more than 5 actions, so move the rest into a "More" menu.
**Seen in:** Google Maps place details, Spotify album (filled Play, then pale Shuffle, Add, More).
**Examples:** `google-maps/notes.md` (Google Maps: place details); `spotify/notes.md` (Spotify: album page)

### Icon fact rows

**Intent:** show several plain facts about one thing (address, hours, phone, website).
```
(icon)  fact
(icon)  fact   ▾ more
(icon)  fact
```
**Why it works:** the icon says what kind of fact it is, so no labels are needed; one fact per line scans fast. **Breaks when:** facts need explaining or comparing, so use a labeled table.
**Seen in:** Google Maps place details.
**Examples:** `google-maps/notes.md` (Google Maps: place details)

### Chart card

**Intent:** show one number or chart that sits next to others like it.
```
┌ [BG] SMALL CAPS LABEL · TIME RANGE   [BG] details · … ┐
│ [SUP] bold title                                       │
│ ────────────────────────────────────────────           │
│ chart, or [MAIN] one big number + grey change line     │
└────────────────────────────────────────────────────────┘
```
**Why it works:** the same head on every card, so you read titles, not layouts; the time range is always in the label. **Breaks when:** a card needs its own filters, so it's a page, not a card.
**Seen in:** PostHog dashboard, Apple Journal Insights card (phone: one big number, two small ones beside it).
**Examples:** `apple-journal-mobile/notes.md` (Apple Journal (iPhone): home); `posthog/notes.md` (PostHog: dashboard)

### Headed list

**Intent:** split one collection's items into a few named lists.
```
[SUP] Heading in the accent color ............ [BG] …
───────────────────────────────────────────────────
  ☐ item
  ☐ item          [BG] small icons / faint tag pills
  [BG] "Add item..." in grey (optional)
(big gap before the next heading)
```
**Why it works:** the heading is the only colored or larger text, so the lists read as separate even without boxes; each list gets its own small menu and its own add row, so actions stay next to what they act on. **Breaks when:** a list has more than about 7 items or there are more than about 5 headings, so split into pages or filters.
**Variant, in a table:** a shaded group band with a tiny caps field name, the value, and a grey count at the right ("STATUS / Done ... 13"). Hide the column that repeats the group value.
**Seen in:** Things project, Asana project list, Airtable grouped grid (variant).
**Examples:** `airtable/notes.md` (Airtable: grid grouped by two fields); `asana/notes.md` (Asana: project list); `things/notes.md` (Things: project with headings)

### Grouped list rows

**Intent:** list a handful of places to go, each with a count.
```
┌ icon  Name ................ [BG] count  › ┐
├──── (line starts after the icon) ─────────┤
│ icon  Name ................ [BG] count  › │
└───────────────────────────────────────────┘
```
**Why it works:** one rounded white box holds the group; thin lines start after the icon, so the icons form a column; grey counts on the right don't compete with the names. Destructive or rare items (trash) go last. **Breaks when:** rows need a second line of detail (use Row: bold fact, grey line); more than about 10 rows (split under two labels).
**Seen in:** Apple Journal journals list.
**Examples:** `apple-journal-mobile/notes.md` (Apple Journal (iPhone): home)

### Setting row

**Intent:** show one setting: what it is, what it does, and its current value.
```
[SUP] bold title                                        [BG] toggle / menu / link button
[BG]  1-2 grey lines: what it does                      (all on one right edge)
```
**Why it works:** the title is what you scan for; the grey line answers "what does this do?" without a help page; the control's state is readable from the column alone. **Breaks when:** the description runs past 2 lines (the setting is too complicated; split it or link out).
**Seen in:** Notion notification settings.
**Examples:** `notion-settings/notes.md` (Notion: notification settings)

### Labeled nav groups

**Intent:** list many pages so the user can find one.
```
[BG] current page (only one in accent color)
LABEL IN SMALL CAPS
   item
   item ›        ← arrow = opens more
──────────
LABEL IN SMALL CAPS
   item
```
**Why it works:** caps labels let you skip whole groups; indents and thin lines show what belongs where. **Breaks when:** a group has more than about 10 items, so split it or nest it.
**Seen in:** Stripe Docs sidebar, Notion settings menu (labels: Account, Workspace).
**Examples:** `stripe-docs/notes.md` (Stripe Docs: section overview)

### Number strip

**Intent:** show a handful of key numbers side by side and let the user pick which one the chart below shows.
```
┌ [MAIN] LABEL   │ [SUP] LABEL   │ LABEL   │ LABEL   ┐
│ 379k ↘ 46%     │ 640k ↘ 35%    │ 2.2M    │ 3.58    │
└ (picked = shaded) ────────────────────────────────┘
  chart of the picked number ↓
```
**Why it works:** same label / number / change stack for each, split by thin lines; picking one is just a shade, so the strip stays calm. **Breaks when:** there are more than 6 numbers, or they don't share a time axis with the chart.
**Seen in:** Plausible dashboard.
**Examples:** `plausible/notes.md` (Plausible: one-page dashboard)

### Tabbed top list

**Intent:** show the top few items for several related breakdowns (sources, pages, countries) in one small panel.
```
┌ [SUP] TAB · TAB · TAB ▾                 [BG] ⤢ ┐
│ Name                                 Visitors   │
│ ▓▓▓▓▓▓▓▓▓▓ item                         350k    │
│ ▓▓ item                                  19k    │
│ (top 9 only)                                    │
└─────────────────────────────────────────────────┘
```
**Why it works:** a pale bar behind each name shows share without a chart; tabs swap the list in place; expand opens the full table. **Breaks when:** the user needs to compare across breakdowns at once, or items need more than one number.
**Seen in:** Plausible dashboard.
**Examples:** `plausible/notes.md` (Plausible: one-page dashboard)

### Option picker

**Intent:** the user must pick one option (size, color, plan) before the main action can happen.
```
[BG] LABEL: [SUP] current pick named
 ○  ○  ◉  ○  ○        ← picked one ringed or filled
┌──┐┌──┐┌──┐┌╱─┐      ← unavailable ones crossed out, kept in place
[BG] one line of help + link
[MAIN] button: pale "Select a size" → solid "Add to cart - $105"
```
**Why it works:** the label names what you picked, so you never have to decode the swatches. Unavailable options stay in their spot, so the grid never jumps. The button says what's missing until you pick, then names the deal.
**Breaks when:** there are more than about 15 options (use a dropdown or search); options need explaining (use cards with a line each).
**Variant:** when the options are looks (color, finish), show swatches under a heading and name the pick in grey ("Choose color / White"); if options differ by more than looks (price, size), use labels.
**Seen in:** Allbirds product page (sizes), IKEA product page (color swatches).
**Examples:** `allbirds/notes.md` (Allbirds: product page, size picked); `ikea/notes.md` (IKEA: product page)

### Choice cards

**Intent:** pick one (or a few) from a short set of options.
```
┌ icon  short phrase ┐ ┌ icon  short phrase ┐
┌ [MAIN] icon  picked (tinted, colored border) ┐
```
**Why it works:** big tap targets, an icon to tell them apart at a glance, and the picked one is the only tinted card. **Breaks when:** options need a sentence each to explain (use radio rows with a grey line).
**Seen in:** Duolingo onboarding.
**Examples:** `duolingo-flow/notes.md` (Duolingo: one question per screen)

### Thumbnail gallery

**Intent:** show one thing from several angles without leaving the page.
```
┌thumb┐ ┌──────────────────────────────┐
│ ▣   │ │                              │
├thumb┤ │   [SUP] big photo            │
│     │ │                              │
├thumb┤ │          [BG] all media · 3D │
└─────┘ └──────────────────────────────┘
```
**Why it works:** a column of small thumbnails with the current one outlined, beside one big plain-backdrop photo; extra media buttons sit on the photo, away from the buy column. **Breaks when:** there are more than about 7 thumbnails (end with "+N"), or images are all the same view.
**Seen in:** IKEA product page.
**Examples:** `ikea/notes.md` (IKEA: product page)

### Message

**Intent:** show one post in a feed of many.
```
[avatar]  [SUP] Bold name  [BG] TAG  [BG] time
          plain text, one or more lines
          [BG] attachment card · reactions · ◯◯ N replies
```
**Why it works:** the same stack every time; names line up on one left edge so you scan who's talking. **Breaks when:** posts are long documents (link to them as a card instead).
**Seen in:** Slack channel with thread.
**Examples:** `slack/notes.md` (Slack: channel with a thread open)

### Message pair

**Intent:** show who said what in a conversation without labels.
```
[SUP] your message: shaded bubble, sans
[MAIN] reply: plain background, different font
       [BG] tiny actions under it (copy, retry, rate)
```
**Why it works:** shading and font tell the two voices apart, so no names or avatars are needed. Actions stay small and only under replies. **Breaks when:** there are more than two people (then names are needed).
**Seen in:** Claude chat.
**Examples:** `claude-chat/notes.md` (Claude: chat with a side panel)

### Reply bar

**Intent:** let the user write the next message, with a few options close at hand.
```
┌ placeholder ("Reply to Claude…")       [BG] 📎 ┐
│ [BG] + · options · tool      [BG] model ▾  [MAIN] ↑ │
└─────────────────────────────────────────────────────┘
```
**Why it works:** one wide box, pinned to the bottom; the options are small and sit on one line inside it, so the typing space leads. **Breaks when:** the options grow past about 4, so move the rest into a + menu.
**Seen in:** Claude chat (01 and 02).
**Examples:** `claude-chat/notes.md` (Claude: chat with a side panel)

### Property section

**Intent:** show the settings of the picked thing in a narrow panel.
```
[BG] Heading                       [BG] icons · +
     [X 0     ] [Y 0     ]
     [W 200   ] [H 200   ]
[BG] Empty heading                            +
```
**Why it works:** a grey heading, then small fields two to a row with one-letter labels; sections with nothing set shrink to a heading and a +. **Breaks when:** a field needs explaining (it isn't a one-letter label any more, so give it a full row).
**Seen in:** Figma design editor.
**Examples:** `figma/notes.md` (Figma: design editor)

### Feature card

**Intent:** show one feature with a picture and a one-sentence reason.
```
┌──────────────────────────────┐
│ [BG] tag (optional)          │
│ [SUP] picture of the feature │
│ [SUP] Name. grey reason  (→) │
└──────────────────────────────┘
```
**Why it works:** the bold name and the grey reason are one sentence, so the name reads as a label and the rest as detail without a second font size. **Breaks when:** the reason needs more than two lines; the arrow has no words (Linear's don't, so say where it goes).
**Seen in:** Linear home page.
**Examples:** `linear-marketing/notes.md` (Linear: home page section)

### Link cards

**Intent:** point to a few next pages, each with a reason to pick it.
```
┌ [SUP] blue title (the link) ┐ ┌ blue title ┐
│ [BG] one or two grey lines   │ │ grey lines │
└──────────────────────────────┘ └────────────┘
```
**Why it works:** the title is the click target, the grey line says what you get, and the cards are light outlines, not heavy boxes. **Breaks when:** there are more than about 6, so use a list with descriptions.
**Seen in:** Stripe Docs overview.
**Examples:** `stripe-docs/notes.md` (Stripe Docs: section overview)

### Shelf

**Intent:** offer a short row of similar things to pick from.
```
[SUP] Shelf heading
┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌──
│   │ │   │ │   │ │   │ │ ▷
└───┘ └───┘ └───┘ └───┘ └──
bold     bold    bold    bold
grey     grey    grey    grey
```
**Why it works:** same size and caption on every item; the cut-off last item says "scroll for more" without a button. **Breaks when:** items aren't alike, or there are fewer than 3 (use cards).
**Seen in:** SoundCloud discover.
**Examples:** `soundcloud/notes.md` (SoundCloud: discover)

### Empty state

**Intent:** tell the user a list or search has nothing to show, and what to do next.
```
┌ box where the list would be ─────────────────────────────┐
│  picture   [MAIN] what happened, plainly                  │
│            [BG] one grey line                             │
│            [SUP] next steps (one button, or folded tips)  │
└───────────────────────────────────────────────────────────┘
```
**Why it works:** the page around it (filters, sort, counts) stays exactly the same, so it reads as "no results", not "broken". The message says what happened in plain words and gives a way forward. **Breaks when:** the message doesn't show or offer to change what caused it (repeat the search term, or the filter, with a way to edit it).
**Seen in:** GitHub search with no results.
**Examples:** `github-states/notes.md` (GitHub: search with no results)
