#!/usr/bin/env bash
# client-down notifier — reference implementation for a Muse hook.
#
# Polls one Mac over SSH. When the on-machine watchdog's attention
# flag is present — or, as a fallback if the watchdog agent itself is
# down, when the app has been down continuously past the fallback
# threshold — it wakes the agent ONCE per episode so the agent can ask
# the owner: "(App) client seems to have closed or crashed on
# (machine) — would you like me to restart it?" It never restarts
# anything itself.
#
# The pattern is the portable part: any poller that can (a) read the
# flag, (b) reach the owner on a surface that works while the client
# is down, and (c) remember "already asked" and "owner said leave it"
# per episode can implement the same contract. This file is the Muse
# hook form (it uses the hook runtime's log / silent / wake).
#
# Episode state (local to the agent's machine):
#   client-down.notified    episode key the owner has been asked about
#   client-down.dismissed   episode key the owner said "leave it" to
#                           (written by the agent after that answer)
#   client-down.firstdown   epoch the notifier first saw the app down
#                           with no flag yet (fallback clock)
#   client-down.flag_epoch  since_epoch of the flag the owner was
#                           last notified at (a changed value is a
#                           new episode: a failed-restart re-flag)

set -euo pipefail
# shellcheck disable=SC1090  # provided by the hook runtime environment
source "$HATCH_HOOK_RUNTIME"

# ---- CONFIG: edit these -------------------------------------------------
APP_PROCESS="Muse"                        # process name on the Mac, as in: pgrep -x "$APP_PROCESS"
SSH_TARGET="user@YOUR-MAC-ADDRESS"          # e.g. a Tailscale or LAN address
# Use a DEDICATED key for this unattended lane, not your primary login
# key; restrict it in the target's authorized_keys (forced command,
# no forwarding, no PTY) so a leaked hook environment cannot become a
# general shell.
SSH_KEY="$HOME/.ssh/client-watchdog_ed25519"
KNOWN_HOSTS="$HOME/.ssh/known_hosts"
REMOTE_STATE_DIR="client-watchdog"          # relative to the Mac's home
FALLBACK_SECS=240                           # down-with-no-flag before waking
STATE_PREFIX="$HOME/hooks/state/client-down"
# Optional proxy/jump for your route — uncomment and edit if needed:
# PROXY_OPTION=(-o "ProxyCommand=your-proxy-command %h %p")
PROXY_OPTION=()
# -------------------------------------------------------------------------

# APP_PROCESS and REMOTE_STATE_DIR are interpolated into a shell
# command string that runs on the remote Mac, so both are restricted
# to a safe character set — a value outside it is a config error,
# never something to quote around. APP_PROCESS may contain spaces
# (e.g. "Google Chrome") but never a quote or shell metacharacter,
# and may not be empty or start with a dash (pgrep would read that
# as options, not a name).
case "$APP_PROCESS" in
  ""|-*|*[!A-Za-z0-9._\ -]*) echo "ERROR: APP_PROCESS is empty, starts with a dash, or has unsafe characters: $APP_PROCESS" >&2; exit 2 ;;
esac
case "$REMOTE_STATE_DIR" in
  ""|*[!A-Za-z0-9._/-]*) echo "ERROR: REMOTE_STATE_DIR is empty or has unsafe characters: $REMOTE_STATE_DIR" >&2; exit 2 ;;
esac

NOTIFIED="${STATE_PREFIX}.notified"
NOTIFIED_FLAG_EPOCH="${STATE_PREFIX}.flag_epoch"
DISMISSED="${STATE_PREFIX}.dismissed"
FIRSTDOWN="${STATE_PREFIX}.firstdown"
DRY="${HATCH_HOOK_DRY_RUN:-0}"
mkdir -p "$(dirname "$STATE_PREFIX")"

write_state() { [ "$DRY" = "1" ] || printf '%s' "$2" > "$1"; }
read_state() { if [ -f "$1" ]; then cat "$1"; fi; }

REMOTE_CMD="if pgrep -x '$APP_PROCESS' >/dev/null; then echo RUNNING; else if [ \$? -eq 1 ]; then echo DOWN; fi; fi
if [ -f ~/${REMOTE_STATE_DIR}/app-attention ]; then echo FLAG-BEGIN; cat ~/${REMOTE_STATE_DIR}/app-attention; echo FLAG-END; fi"

OUT="$(timeout 45 ssh -o BatchMode=yes -o ConnectTimeout=20 \
  -o UserKnownHostsFile="$KNOWN_HOSTS" "${PROXY_OPTION[@]}" \
  -i "$SSH_KEY" -o IdentitiesOnly=yes "$SSH_TARGET" "$REMOTE_CMD" 2>/dev/null)" \
  || { log "ssh probe failed" '{}'; silent "lane unreachable — cannot judge client state" '{}'; exit 0; }

APP_STATE="$(printf '%s\n' "$OUT" | awk '/^(RUNNING|DOWN)$/{print; exit}')"
# Parse the flag ONLY between its delimiters — a login banner or
# profile line elsewhere in the SSH output must not fake a flag —
# and take the first match per key.
FLAG_REASON="$(printf '%s\n' "$OUT" | awk -F= '/^FLAG-BEGIN$/{f=1; next} /^FLAG-END$/{f=0} f && /^reason=/{print $2; exit}')"
FLAG_SINCE_EPOCH="$(printf '%s\n' "$OUT" | awk -F= '/^FLAG-BEGIN$/{f=1; next} /^FLAG-END$/{f=0} f && /^since_epoch=/{print $2; exit}')"
FLAG_SINCE="$(printf '%s\n' "$OUT" | awk -F= '/^FLAG-BEGIN$/{f=1; next} /^FLAG-END$/{f=0} f && /^since=/{sub(/^[^=]*=/,""); print; exit}')"
FLAG_MACHINE="$(printf '%s\n' "$OUT" | awk -F= '/^FLAG-BEGIN$/{f=1; next} /^FLAG-END$/{f=0} f && /^machine=/{print $2; exit}')"
NOW="$(date +%s)"

if [ "$APP_STATE" != "RUNNING" ] && [ "$APP_STATE" != "DOWN" ]; then
  # The probe answered but said nothing recognizable (empty output,
  # a remote pgrep error printed as neither RUNNING nor DOWN, ...).
  # That is "cannot judge", NOT "down" — never start the fallback
  # clock on it.
  log "probe returned no state" '{}'
  silent "probe returned no state — cannot judge client state" '{}'
  exit 0
fi

if [ "$APP_STATE" = "RUNNING" ] && [ -z "$FLAG_REASON" ]; then
  [ -f "$NOTIFIED" ] && write_state "$NOTIFIED" ""
  [ -f "$DISMISSED" ] && write_state "$DISMISSED" ""
  [ -f "$NOTIFIED_FLAG_EPOCH" ] && write_state "$NOTIFIED_FLAG_EPOCH" ""
  [ -f "$FIRSTDOWN" ] && write_state "$FIRSTDOWN" ""
  log "client healthy" '{}'
  silent "client running, no attention flag" '{}'
  exit 0
fi

EPISODE=""; REASON=""; SINCE_HUMAN=""
if [ -n "$FLAG_REASON" ]; then
  # One episode per outage: if the fallback clock already started
  # for this outage, keep its episode key even now that the flag
  # exists — switching keys here would ask (and un-dismiss) twice.
  # Exception: a flag whose since_epoch differs from the one this
  # outage was already notified at is a NEW episode — the watchdog
  # rewrites the flag after a failed owner-approved restart, and
  # that failure must reach the owner, not read as "already asked".
  FD_EARLY="$(read_state "$FIRSTDOWN")"
  NFE="$(read_state "$NOTIFIED_FLAG_EPOCH")"
  # Record the first flag epoch seen for this outage immediately —
  # the notified/dismissed checks below can exit silently, and the
  # failed-restart comparison needs the value even if no wake ever
  # fired while this flag was current.
  if [ -z "$NFE" ] && [ -n "$FLAG_SINCE_EPOCH" ]; then
    write_state "$NOTIFIED_FLAG_EPOCH" "$FLAG_SINCE_EPOCH"; NFE="$FLAG_SINCE_EPOCH"
  fi
  if [ -n "$FLAG_SINCE_EPOCH" ] && [ -n "$NFE" ] && [ "$FLAG_SINCE_EPOCH" != "$NFE" ]; then
    EPISODE="flag-${FLAG_SINCE_EPOCH}"
    # The episode has switched to the flag's key for good: drop the
    # fallback clock, or the next poll would revert to hook-<FD>,
    # match neither notified nor dismissed, and ask a second time.
    write_state "$FIRSTDOWN" ""
  elif [ -n "$FD_EARLY" ]; then EPISODE="hook-${FD_EARLY}"
  else EPISODE="flag-${FLAG_SINCE_EPOCH:-unknown}"; fi
  REASON="$FLAG_REASON"
  SINCE_HUMAN="$FLAG_SINCE"
else
  FD="$(read_state "$FIRSTDOWN")"
  if [ -z "$FD" ]; then
    write_state "$FIRSTDOWN" "$NOW"
    log "client down, no flag yet — fallback clock started" '{}'
    silent "client down, fallback clock started" '{}'
    exit 0
  fi
  AGE=$((NOW - FD))
  if [ "$AGE" -lt "$FALLBACK_SECS" ]; then
    log "client down, no flag, ${AGE}s elapsed" '{}'
    silent "client down under fallback threshold" '{}'
    exit 0
  fi
  EPISODE="hook-${FD}"
  REASON="down"
  SINCE_HUMAN="$(date -d "@$FD" '+%Y-%m-%d %H:%M:%S %Z' 2>/dev/null || date -r "$FD" '+%Y-%m-%d %H:%M:%S %Z')"
fi

if [ "$(read_state "$NOTIFIED")" = "$EPISODE" ]; then
  silent "already asked the owner about this episode" '{}'
  exit 0
fi
if [ "$(read_state "$DISMISSED")" = "$EPISODE" ]; then
  silent "owner said leave it for this episode" '{}'
  exit 0
fi

write_state "$NOTIFIED" "$EPISODE"
[ -n "$FLAG_REASON" ] && [ -n "$FLAG_SINCE_EPOCH" ] && write_state "$NOTIFIED_FLAG_EPOCH" "$FLAG_SINCE_EPOCH"
# Values reach the payload from a remote machine (its computer name
# can legitimately contain quotes), so escape them for JSON instead
# of interpolating raw.
json_escape() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' | tr -d '\000-\037'; }
PAYLOAD="$(printf '{"machine":"%s","reason":"%s","since":"%s","episode":"%s","app_state":"%s"}' "$(json_escape "${FLAG_MACHINE:-unknown}")" "$(json_escape "$REASON")" "$(json_escape "$SINCE_HUMAN")" "$(json_escape "$EPISODE")" "$(json_escape "$APP_STATE")")"
log "client needs attention" "$PAYLOAD"
wake "client_down" "$PAYLOAD"
