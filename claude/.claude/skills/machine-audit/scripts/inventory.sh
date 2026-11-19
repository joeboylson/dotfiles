#!/usr/bin/env bash
# Read-only machine inventory for the machine-audit skill. Changes nothing.
# Works on macOS and Linux; sections whose tools are missing are skipped.
set -u

have() { command -v "$1" >/dev/null 2>&1; }
section() { printf '\n== %s ==\n' "$1"; }
OS="$(uname -s)"

section "MEMORY"
if [ "$OS" = Darwin ]; then
  sysctl -n hw.memsize | awk '{printf "%.0f GB total\n", $1/1073741824}'
  memory_pressure 2>/dev/null | tail -1
else
  free -h
  [ -r /proc/pressure/memory ] && cat /proc/pressure/memory
fi

section "MEMORY BY APP (MB, top 30)"
ps -axo rss=,comm= | awk '{
  rss=$1; $1=""; c=$0
  if (match(c, /\/[^\/]+\.app\//)) app=substr(c, RSTART+1, RLENGTH-2)
  else { n=split(c, a, "/"); app=a[n] }
  s[app]+=rss
} END { for (k in s) printf "%7.0f  %s\n", s[k]/1024, k }' | sort -rn | head -30

section "CONTAINERS"
if have docker && docker info >/dev/null 2>&1; then
  docker ps -a --format '{{.Names}}\t{{.Label "com.docker.compose.project"}}\t{{.Status}}\t{{.Image}}'
  echo "-- memory"; docker stats --no-stream --format '{{.Name}}\t{{.MemUsage}}' 2>/dev/null
  echo "-- unused volumes: $(docker volume ls -qf dangling=true | wc -l | tr -d ' ')"
else
  echo "docker not running or not installed"
fi
have orb && { echo "-- orbstack"; orb config show 2>/dev/null | awk '/memory|cpu/'; }
have colima && colima list 2>/dev/null

section "VMS"
have multipass && multipass list 2>/dev/null
have limactl && limactl list 2>/dev/null
have VBoxManage && VBoxManage list runningvms 2>/dev/null

section "BACKGROUND SERVICES"
if [ "$OS" = Darwin ]; then
  echo "-- login items"
  osascript -e 'tell application "System Events" to get the name of every login item' 2>/dev/null
  for dir in "$HOME/Library/LaunchAgents" /Library/LaunchAgents /Library/LaunchDaemons; do
    [ -d "$dir" ] || continue
    echo "-- $dir"
    find "$dir" -maxdepth 1 -name '*.plist' | while read -r f; do
      args=$(plutil -extract ProgramArguments json -o - "$f" 2>/dev/null | cut -c1-140)
      [ -z "$args" ] && args=$(plutil -extract Program raw "$f" 2>/dev/null)
      printf '%s  %s\n' "$(basename "$f")" "$args"
    done
  done
  echo "-- running non-Apple launchd jobs"
  launchctl list | awk 'NR>1 && $1!="-" && $3 !~ /^com\.apple|^application\./'
else
  have systemctl && systemctl --user list-units --type=service --state=running --no-pager 2>/dev/null
fi
echo "-- crontab"; crontab -l 2>/dev/null || echo "none"

section "LISTENING PORTS"
if have lsof; then
  lsof -nP -iTCP -sTCP:LISTEN 2>/dev/null | awk 'NR>1 {print $1, $2, $9}' | sort -u
elif have ss; then
  ss -ltnp
fi

section "APPS"
[ -d /Applications ] && ls /Applications
[ -d "$HOME/Applications" ] && { echo "-- ~/Applications"; ls "$HOME/Applications"; }

section "PACKAGE MANAGERS"
have brew && { echo "-- brew leaves"; brew leaves | tr '\n' ' '; echo; echo "-- casks"; brew list --cask 2>/dev/null | tr '\n' ' '; echo; }
have npm && { echo "-- npm -g"; npm ls -g --depth=0 2>/dev/null; }
have pipx && { echo "-- pipx"; pipx list --short 2>/dev/null; }
have uv && { echo "-- uv tools"; uv tool list 2>/dev/null; }

section "~/.local/bin"
[ -d "$HOME/.local/bin" ] && find "$HOME/.local/bin" -maxdepth 1 -mindepth 1 | while read -r f; do
  if [ -L "$f" ]; then
    t=$(readlink "$f"); [ -e "$f" ] && s=ok || s=BROKEN
    printf '%s -> %s [%s]\n' "$(basename "$f")" "$t" "$s"
  else
    printf '%s\n' "$(basename "$f")"
  fi
done

section "CLAUDE CODE"
C="$HOME/.claude"
if [ -d "$C" ]; then
  echo "-- sizes"; du -sh "$C"/projects "$C"/plugins "$C"/skills "$C"/file-history 2>/dev/null
  echo "-- top-level files"; find "$C" -maxdepth 1 -type f -exec basename {} \; | sort
  echo "-- skills"; find "$C/skills" -maxdepth 1 -mindepth 1 2>/dev/null | while read -r s; do
    [ -L "$s" ] && printf '%s -> %s\n' "$(basename "$s")" "$(readlink "$s")" || basename "$s"; done
  echo "-- commands"; ls "$C/commands" 2>/dev/null
  echo "-- memory folders (file counts)"
  find "$C/projects" -maxdepth 2 -type d -name memory 2>/dev/null | while read -r m; do
    printf '%4s  %s\n' "$(ls "$m" | wc -l | tr -d ' ')" "$m"; done | sort -rn | head -15
  if have python3; then
    echo "-- hooks and MCP servers"
    python3 - <<'EOF'
import json, os
home = os.path.expanduser('~')
try:
    s = json.load(open(f'{home}/.claude/settings.json'))
    for ev, entries in s.get('hooks', {}).items():
        for e in entries:
            for h in e.get('hooks', []):
                print(f"hook {ev} [{e.get('matcher', '*')}]: {h.get('command', '')[:110]}")
except Exception as ex:
    print('settings.json:', ex)
try:
    d = json.load(open(f'{home}/.claude.json'))
    for name, cfg in d.get('mcpServers', {}).items():
        print(f"mcp {name}: {cfg.get('url') or cfg.get('command')}")
    for proj, v in d.get('projects', {}).items():
        for name in v.get('mcpServers', {}):
            print(f"mcp {name} (project {proj})")
except Exception as ex:
    print('.claude.json:', ex)
EOF
    echo "-- typed /command counts (misses auto-loaded skills)"
    python3 - <<'EOF'
import json, re, collections, os
p = os.path.expanduser('~/.claude/history.jsonl')
c = collections.Counter()
if os.path.exists(p):
    for line in open(p):
        try:
            t = json.loads(line).get('display', '')
        except Exception:
            continue
        m = re.match(r'\s*/([\w:-]+)', t)
        if m:
            c[m.group(1)] += 1
for k, v in c.most_common(40):
    print(f"{v:5d} /{k}")
EOF
  fi
else
  echo "no ~/.claude"
fi
