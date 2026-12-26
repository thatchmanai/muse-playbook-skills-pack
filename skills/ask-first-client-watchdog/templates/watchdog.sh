#!/usr/bin/env bash
# client-watchdog — ASK-FIRST watchdog for a desktop agent client (macOS).
#
# Design rule: this script NEVER relaunches the app on its own. The
# owner may have closed the app deliberately (a presentation, focused
# work, a test), and an auto-relaunch would undo that within minutes.
# The watchdog only DETECTS and raises an attention flag; the agent
# asks the owner, and a restart happens only on the owner's word —
# either the agent restarts the app directly, or it drops the
# restart-request file this script honors.
#
# Why detection-only can be enough: some macOS agent clients register
# with RunningBoard as always-on apps, and macOS relaunches them after
# any exit — clean quit included — within a few minutes.
# Verify that for YOUR app before relying on it (see SKILL.md, Step 0).
# The down threshold below sits past that resurrection window, so a
# flag means the process remained absent past the threshold. One exception observed
# in testing: after repeated rapid kills, the resurrection backs off
# and the app can stay down — exactly the case the flag exists for.
#
# Runs every 2 minutes under a per-user LaunchAgent (template plist
# alongside this file). State and logs live in STATE_DIR.

set -u

# ---- CONFIG: edit these -------------------------------------------------
APP_PROCESS="${APP_PROCESS:-Muse}"        # process name, as in: pgrep -x "$APP_PROCESS"
APP_NAME="${APP_NAME:-Muse}"              # app name, as in: open -a "$APP_NAME"
STATE_DIR="${STATE_DIR:-$HOME/client-watchdog}"
DOWN_TICKS_NEEDED=2     # consecutive not-running checks before flagging
                        # (2 ticks at a 120 s interval ≈ 2–4 min down)
STRIKES_NEEDED=3        # consecutive failed responsiveness probes
                        # before flagging a hang (≈ 4–6 min)
# -------------------------------------------------------------------------

FLAG="$STATE_DIR/app-attention"
REQ="$STATE_DIR/restart-request"
STATE="$STATE_DIR/state"
LOGF="$STATE_DIR/watchdog.log"
mkdir -p "$STATE_DIR"

now_s() { date '+%Y-%m-%d %H:%M:%S %Z'; }
log() { echo "$(now_s) $1" >> "$LOGF"; }

strikes=0; down_ticks=0; seen_pid=""
# Read state WITHOUT sourcing it: the state file is data, and sourcing
# it would execute anything written there and let it redefine this
# script's own variables (paths, thresholds). Parse only the three
# known keys, and only accept numeric values for them.
if [ -f "$STATE" ]; then
  while IFS='=' read -r _k _v; do
    case "$_v" in ""|*[!0-9]*) continue ;; esac
    case "$_k" in
      strikes) strikes="$_v" ;;
      down_ticks) down_ticks="$_v" ;;
      seen_pid) seen_pid="$_v" ;;
    esac
  done < "$STATE"
fi
save_state() { printf 'strikes=%s\ndown_ticks=%s\nseen_pid=%s\n' "$strikes" "$down_ticks" "$seen_pid" > "$STATE"; }

write_flag() { # $1 = reason (down|unresponsive)
  [ -f "$FLAG" ] && return 0
  local machine
  machine="$(scutil --get ComputerName 2>/dev/null || hostname -s)"
  {
    echo "machine=$machine"
    echo "reason=$1"
    echo "since_epoch=$(date +%s)"
    echo "since=$(now_s)"
    echo "last_pid=${seen_pid:-none}"
  } > "$FLAG"
  log "ATTENTION ($1) — flag written; the agent will ask the owner"
}

# 1) An explicit restart request is the ONLY start path. It is dropped
#    by the agent after the owner says yes.
if [ -f "$REQ" ]; then
  rm -f "$REQ"
  pid_before="$(pgrep -x "$APP_PROCESS" | head -1)"
  pkill -x "$APP_PROCESS" 2>/dev/null; sleep 2
  # A hung process may ignore SIGTERM; escalate before relaunching,
  # or the "new" process found below is the same hung one.
  if [ -n "$pid_before" ] && kill -0 "$pid_before" 2>/dev/null; then
    pkill -9 -x "$APP_PROCESS" 2>/dev/null; sleep 1
  fi
  open -ga "$APP_NAME" 2>/dev/null
  sleep 5
  newpid="$(pgrep -x "$APP_PROCESS" | head -1)"
  if [ -z "$newpid" ] || [ "$newpid" = "$pid_before" ]; then
    # A failed restart is NOT a completed one. Replace the flag so
    # it carries a fresh since_epoch: the notifier keys episodes to
    # that value, and reusing the old one would read as "already
    # asked" and stay silent about the failure forever.
    log "RESTART FAILED (owner-approved request) — no new process after open; flag refreshed"
    strikes=0; down_ticks="$DOWN_TICKS_NEEDED"; seen_pid=""
    rm -f "$FLAG"; write_flag down; save_state
    exit 0
  fi
  log "RESTART (owner-approved request) -> pid $newpid"
  strikes=0; down_ticks=0; seen_pid="$newpid"; rm -f "$FLAG"; save_state
  exit 0
fi

pid="$(pgrep -x "$APP_PROCESS" | head -1)"
if [ -z "$pid" ]; then
  down_ticks=$((down_ticks + 1)); strikes=0
  if [ "$down_ticks" -ge "$DOWN_TICKS_NEEDED" ]; then write_flag down; fi
  save_state
  exit 0
fi

# 2) App is running and visible to System Events: clear any flag.
#    (This is a process-visibility check, not a true in-app
#    responsiveness test — see SKILL.md on probes and permissions.)
if osascript -e "tell application \"System Events\" to tell process \"$APP_PROCESS\" to get name" >/dev/null 2>&1; then
  if [ -f "$FLAG" ]; then
    rm -f "$FLAG"
    log "CLEAR — app visible again (pid $pid)"
  fi
  strikes=0; down_ticks=0; seen_pid="$pid"; save_state
  exit 0
fi

# 3) Running but not answering: count strikes toward a hang flag.
#    Never restart on strikes — a hang is the owner's call too.
strikes=$((strikes + 1)); down_ticks=0; seen_pid="$pid"
if [ "$strikes" -ge "$STRIKES_NEEDED" ]; then write_flag unresponsive; fi
save_state
exit 0
