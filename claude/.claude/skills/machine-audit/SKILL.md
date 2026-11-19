---
name: machine-audit
description: Audit everything running and installed on this machine — memory use, containers and VMs, background services, apps, CLIs, home-grown tools, and Claude Code's own settings, hooks, skills and memory — then walk the user through cleaning it up one decision at a time. Use when the user says the machine feels slow or heavy, RAM is high, "audit my machine", "what do we have installed", "lighten the load", or "/machine-audit".
---

# Machine audit

Take stock of a machine, show the user what's using memory and what's no longer
needed, then clean it up **only with their yes on each item**. Works on macOS and
Linux. Discover what's there; never assume a fixed list of tools.

Three phases. Don't skip ahead.

## Phase 1 — Inventory (read-only)

Run the bundled script first. It only reads; it changes nothing.

```bash
bash <skill dir>/scripts/inventory.sh > <scratchpad>/inventory.txt 2>&1
```

Then dig into whatever it surfaces. Look at all of these:

1. **Memory, honestly.** Total RAM, and real pressure (`memory_pressure` on macOS,
   `free -h` / PSI on Linux). "High % used" is often file cache the OS hands back
   on demand — say so if pressure is low. Group resident memory by app, not by
   process, so 40 browser helpers read as one browser.
2. **Containers and VMs.** Docker/OrbStack/Colima/Podman containers by compose
   project, their memory, their volumes, `docker system df` (unused volumes and
   build cache are often 100+ GB). The container runtime's own memory cap
   (e.g. `orb config show` → `memory_mib`). Multipass/UTM/Parallels/Lima VMs.
3. **Background services.** Login items, user and system LaunchAgents/Daemons
   (macOS) or systemd user units and cron (Linux). For each non-OS one: what it
   runs, whether it's alive, whether it restarts itself.
4. **Listening ports** — map each to the process and the service above.
5. **Apps and CLIs.** `/Applications` and `~/Applications`, Homebrew leaves and
   casks, global npm / pipx / uv tools, `~/.local/bin`. Flag duplicates (two
   browsers, two terminals), dead symlinks, `.bak` binaries, rarely used big apps.
6. **Home-grown tools.** The user's own project folders with last-modified dates
   and sizes; which ones back a running service; which are stale.
7. **Claude Code.** `~/.claude/settings.json` (hooks, permissions, `autoMode`
   environment text), every `settings.local.json` and project `.claude/settings*`
   (hooks hide there too), `~/.claude.json` MCP servers (are they reachable?),
   global `CLAUDE.md` and any reminder files, skills and commands (and where each
   is symlinked from), plugins, memory folders (check the one actually loaded vs.
   the one `CLAUDE.md` points at), `~/.claude/projects` size, old settings backups.
   Usage: count typed `/commands` in `~/.claude/history.jsonl` — and say that this
   misses skills Claude loads on its own or other skills call.

## Phase 2 — Report

One terminal report, short. Lead with the memory table (what's using it, in GB),
then a section per area above. For each finding: what it is, the evidence, and a
one-word lean (keep / stop / remove / archive / ?). Mark anything you couldn't
identify with `?` — never guess what a home-grown tool does. Change nothing yet.

## Phase 3 — Decide and act, one item at a time

Walk the open decisions **one at a time** (the way `/grill-me` or `/one-by-one`
does). For each:

- Lead with the decision. Give numbered options, a one-line concrete example of
  what each means in practice, and your recommendation with a one-clause reason.
- If the answer can be found by looking (what started this container? does
  anything still reference this skill?), look instead of asking.
- Act right after the yes, verify it landed, report in a line, then ask the next.
- If an answer changes a later item, say so when you reach it.

Order: biggest memory wins first (containers, VMs, runaway services), then
background services, apps, home-grown projects, Claude config, then disk.

### Before acting — checks that have bitten before

- **"Orphan" containers**: check `HostConfig.AutoRemove` and the command before
  calling them leaks — `docker compose run --rm` jobs are short-lived on purpose.
- **Removing a stack**: map containers → their named volumes first; a shared
  compose project can't be `down`ed without taking the stack you're keeping.
  Never touch containers something started in the last few minutes — another
  session may own them.
- **Restarting the container runtime** (to apply a memory cap) kills running
  jobs — check for active work and defer if there is any.
- **Deleting a repo or folder**: `git status` and unpushed commits first. Archive
  untracked work instead of deleting it unless the user says delete.
- **Moving a folder**: check running processes with that path, launch agents and
  symlinks pointing in, git worktrees (`git worktree repair <new paths>` after),
  and compiled binaries with the path baked in (`strings <bin> | grep <path>`).
- **Removing a binary or tool**: search every `.claude/settings*.json` (global and
  per-project), shell rc files and launch agents for references to it, or the
  next session will throw "hook failed: No such file".
- **Removing a skill**: check whether a kept skill calls it; flag the dependency
  and let the user pick both together.
- **Disabling a service**: `launchctl bootout gui/$(id -u)/<label>` then rename the
  plist to `.disabled` (macOS); `systemctl --user disable --now` (Linux).
- **Rules/hooks that block work**: if a hook stops a task it shouldn't, name it as
  a finding.

### Mechanics that work

- zsh doesn't word-split `$VAR` — use arrays (`X=(a b c); cmd $X`), and guard globs
  with `unsetopt nomatch` or use `find`.
- Edit JSON config (`settings.json`, `~/.claude.json`) with a small Python script:
  back up first, write to a temp file, `os.replace`. `claude mcp remove` flags vary
  by version.
- Finder AppleScript is often blocked; move user-owned apps with
  `mv <path> ~/.Trash/`. The terminal usually can't read or empty the Trash —
  tell the user to empty it from the Dock.
- Anything root-owned (system apps, system daemons) needs `sudo`: hand the user
  one ready-to-paste `! sudo …` line instead of trying.
- Account-level things (claude.ai connectors, cloud settings) can't be changed
  from here — say where the user changes them.
- Archive, don't delete, unless told otherwise. Ask once where archives go
  (default: an existing `Archives`/`4_Archives` folder; else
  `~/Archives/machine-audit-<date>/`), and mirror the original folder layout there.
- When the user asks for a commit, show `git status` and scan the diff for
  secrets first.

## Finish

A tight recap: what changed (memory and disk freed, with numbers), what was
archived and where, and a numbered list of what's left for the user to do by hand.
Re-measure memory after the big changes so the numbers are real, not estimated.
