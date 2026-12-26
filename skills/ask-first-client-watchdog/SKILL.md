# Ask-First Client Watchdog

If your assistant works through a desktop client app, that app is the
assistant's hands. When it dies or hangs, the assistant is blind until
it comes back — so the obvious fix is a watchdog that relaunches it.
That watchdog creates a worse failure: the owner closes the client
deliberately — mid-presentation, for focus, to test something — and
the watchdog undoes the close within minutes, every time. And on
macOS, the relaunch half of the watchdog may already be redundant depending on the app.

This playbook builds the watchdog the other way around: it detects,
the owner decides, and a restart happens only on the owner's word.

*Prevents:* an automation silently overriding the owner's deliberate
close; a dead client going unnoticed for hours; the owner being asked
the same question five times about one outage.

## Step 0 — Check Whether the Platform Already Resurrects the App

Before building anything, find out whether you need a relauncher at
all. On macOS, some agent clients register with RunningBoard as
always-on apps, and macOS relaunches them after *any* exit — clean
quit included.

- Inspect the app's launchd job:
  `launchctl print gui/$(id -u) | grep -A2 <app>` — look for the job's
  properties: `managed_by = com.apple.runningboard` and a
  `minimum runtime` set absurdly high (the reference setup showed
  2147483647 seconds) are the always-on signature.
- Verify empirically, because the registration is the app's choice,
  not a platform guarantee: quit the app cleanly and time its return;
  repeat with a force kill; repeat with the app's crash handler
  killed too. In the reference setup the app returned every time,
  in roughly 40 seconds to 3 minutes.
- Record the exception: under repeated rapid kills, the resurrection
  *backs off* and eventually stops, leaving the app down. That backed-
  off state — plus genuine hangs — is the real case to cover. A
  single exit almost never is.

If your app is not resurrected by the platform, this playbook still
applies; the ask simply matters more, because nothing else is coming
to restart the app either.

## The Rule

**The watchdog detects. Only the owner starts.**

- The on-machine watchdog never relaunches the app on its own
  authority. It writes an *attention flag* and stops there.
- A start happens only on the owner's yes, by one of two routes:
  a *restart-request file* dropped by the agent for the watchdog to
  honor, or the agent restarting the app directly over its remote
  lane. Neither route ever fires without that yes.
- The owner is asked **once per episode**. "Leave it closed" is
  recorded against that episode and the question is never repeated
  for it. A new episode — the app recovered, then went down again —
  is a new question.

## The Three Pieces

**1. The detector (on the machine).** A LaunchAgent runs a small
script every 2 minutes (`templates/watchdog.sh`,
`templates/com.example.clientwatchdog.plist`):

- App not running for 2 consecutive checks (~2–4 minutes; set the
  tick count from your Step 0 timings so the total sits past the
  resurrection window you actually observed, so a brief exit never
  flags) → write the attention flag, reason `down`.
- App running but failing a responsiveness probe on 3 consecutive
  checks. (The shipped detector's probe is a System Events
  process-visibility check, not a true in-app responsiveness test,
  and it needs macOS Automation permission for System Events;
  substitute a real probe for your app if you need one.)
  checks (~4–6 minutes, the hang case) → write the flag, reason
  `unresponsive`. Still no restart.
- Restart-request file present → restart, consume the file, log it.
  Trust boundary: the restart-request file is a local convenience
  signal, not an authorization. Keep the state directory writable
  only by the owner's own account, and treat anything that can write
  there as already inside the owner's trust boundary; the owner's
  yes (above) is the authorization, the file only carries it.
- App healthy again → clear the flag and log the recovery.
- The flag is a small key=value file: machine, reason, since_epoch,
  since, last pid. Only transitions are logged.

**2. The notifier (on the agent's side).** A poller checks the flag
every few minutes (`templates/notifier-hook.sh` is the reference
form, a Muse hook). When the flag is up, it wakes the agent once,
with the episode identified by the flag's timestamp. It also keeps a
fallback: if it sees the app down continuously for ~4 minutes with
*no* flag — the detector itself may be the thing that died — it
wakes the agent on its own clock. If the lane to the machine is
unreachable, it stays silent: unreachable is not the same claim as
down, and it must not cry wolf about it.

**3. The ask (the agent).** On a wake, the agent first *re-verifies*
— process check and flag read, live — because the app may have
recovered between the flag and the wake. If it is still down, the
agent asks the owner, on a surface that works while the client is
down:

> "(App) client seems to have closed or crashed on (machine) — would
> you like me to restart it?"

…with one-tap answers, **Yes, restart it** / **Leave it closed**, and
one short evidence line (down since when, the reason). On Yes: the
agent restarts the app, confirms the new process id, and reports it.
On Leave it: the agent records the dismissal against the episode —
in the template, it writes the wake payload's `episode` value into
the notifier's dismissed state file (`client-down.dismissed`, beside
the notified/firstdown files) — and the notifier stays silent for
the rest of it.

## Why the Question Says "Closed or Crashed"

Because the watchdog often cannot reliably tell the difference, and the design must not
pretend to. In the reference setup, a clean quit and a force kill left identical traces —
no crash report, no usable log line. Genuine crashes are the
exception: they leave crash-report dumps behind. So the honest
question covers both, and the honest threshold is duration, not
cause: an app that is still down past the resurrection window needs
a decision, whatever made it exit.

## Test Protocol

Do not trust this system until it has fired for real:

1. **Healthy dry run.** With the app up, run the notifier once by
   hand. It must stay silent.
2. **Hold-down test.** Keep killing the app as the platform
   resurrects it, for ~8 minutes. Expect: the flag once the app stays
   down past the threshold, exactly one wake, exactly one question.
3. **Answer Yes.** The agent restarts the app; verify the new process
   id and that the flag clears on the next healthy check.
4. **Repeat and answer Leave it.** Verify no second question arrives
   for that episode, and that a later, separate episode asks again.

## Limits

- A hang in which the app still answers the responsiveness probe
  (alive, data flowing, only input dispatch stuck) defeats the probe.
  The reference setup covers that case with the agent's remote
  restart lane when a job reports the deadlock — a human-in-the-loop
  path, not this watchdog.
- The question must reach the owner while the client is down. If the
  only surface is the client itself, the ask has nowhere to go —
  pick a notifier channel that lives elsewhere.
- This is a consent mechanism, not a monitoring platform. It answers
  one question — *the client is down; may I restart it?* — and
  deliberately nothing more.

## Setup Checklist

1. Run Step 0 for your app and record the resurrection timings; set
   the down threshold past the longest observed return.
2. Install the detector: edit the config block in
   `templates/watchdog.sh` (process name, app name, state directory),
   copy it to the machine (the template plist runs it via
   `/bin/bash`, so it needs no exec bit; `chmod +x` it only if you
   also run it by hand), install the plist with your label
   and paths, bootstrap it, and confirm a healthy tick writes state
   and no flag.
3. Wire the notifier: point the template at your machine and lane,
   register it with your agent runtime, dry-run it healthy.
4. Agree the exact question wording and the two answers with the
   owner before the first real episode.
5. Run the full test protocol, both answers, before calling it done.
6. Reversal: boot out the LaunchAgent, delete the plist and state
   directory, disable the notifier. Nothing else was changed.
