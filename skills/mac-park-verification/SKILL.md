# Mac Park Verification — channel offline is not machine down, and parked means read back

## When this applies

- A paired Mac's control channel reads offline and anyone is about to
  report the machine down — or start recovering it.
- A scheduled or manual audit of a Mac's running apps and windows.
- Putting a never-sleep Mac into its idle "parked" display state
  (a status page held fullscreen), or reporting that it is parked.
- Any repeat of the same outage on the same machine.

## Why

In the reference setup, one machine's control channel dropped
repeatedly across a whole day while the machine itself never went
down — unbroken uptime, reachable over an independent lane the whole
time. Recovery waited for the owner to prompt each option; a power
cycle was reported as running before anyone had verified the control
for it existed in the surface being used (it did not); and the actual
fault turned out to be the network node the machine sat behind — its
backhaul intermittently not forwarding traffic while clients stayed
associated. Separately, a read-only maintenance audit launched two
browsers that were not running, because its script addressed them in
a way that starts them, and created windows the audit then had to
clean up. And "parked" was reported more than once on evidence that
proved nothing — an empty window list is equally consistent with a
windowless app and a fullscreen window in an unshown Space. The three
procedures below are the counters: classify before reporting, audit
without launching, and park only on read-back.

Local placeholders to set before use: `<PARK-MACHINE>` (the machine
with the native park app), `<DISPLAY-MACHINE>` (a machine parked via
a browser host), `<PARK-APP>`, `<PARK-STATUS-FILE>`, `<PARK-LOG>`,
`<BOARD-FILE>` (your shared machine-claim board).

## 1. Classify an offline reading before reporting it

- Treat a control channel reading offline as a statement about that
  channel, never by itself as proof the machine is down, asleep,
  rebooted, or wedged.
- Cross-check an independent lane before reporting the machine down:
  SSH, another paired machine, a LAN scan or address-resolution /
  service-advertisement check, or the machine's heartbeat log. Name
  which lanes answered, which failed, and at what times.
- Read uptime continuity when a lane answers. Unbroken uptime with a
  dead channel separates a link or relay fault from a crash, sleep,
  or reboot; a fresh uptime proves a restart actually happened.
- Check corroborating clients that share the same network node, and
  whether gateway traffic fails while the machine stays associated
  with the network. Staying associated is not proof traffic is being
  forwarded, and several clients flapping in the same minutes points
  at the node or its backhaul rather than at one machine.
- Report disagreement between lanes exactly as disagreement, with the
  fault layer the evidence supports and the layer it does not. Never
  collapse "channel offline," "machine unreachable," and "machine
  down" into one claim.

## 2. Run the authorized recovery ladder unprompted

- When the owner has pre-authorized a recovery ladder for a named
  machine, run it when its trigger is met without waiting to be
  prompted. The authorization covers the named steps in their named
  order; a new or more destructive step still needs the owner's word
  first.
- Order steps from least to most disruptive. Cross-check first; then
  restart the assistant's client app or service through the alternate
  lane when the machine is up but its channel is down, and verify the
  channel returns before going further.
- Restart the serving network node before rebooting the machine when
  the evidence points at the node or gateway, or when both the
  channel and the alternate lane are down. Warn that clients on that
  node will dip briefly, and verify recovery from heartbeat or
  gateway evidence rather than from the node's app alone.
- Keep a hard power cycle through a smart plug as the last step, for
  a genuinely wedged machine only. Remote checks alone cannot prove
  a machine is wedged rather than healthy but network-isolated, and
  cutting power to a live machine risks unsaved work and disk
  damage — so the cycle needs the owner's confirmation, or local
  corroboration that the machine itself is unresponsive, first.
  Leave power off for a full 30 to 60 seconds before restoring it,
  and verify the machine returns with a fresh uptime and a live
  channel.
- Verify the control for a step actually exists and is reachable in
  the surface you will use — the named device tile or control being
  visible there — before saying the step is running. If the control
  is absent, say so, name the exact step that would surface it, and
  keep working the other lanes instead of reporting an action that
  never started.
- Put an authorized ladder in place before its supervised test when
  the owner directs that order, and label each untested step untested
  until a read-back proves it. A step that might not work is still
  worth its place when the owner judges the outage risk higher, but
  never promise it will recover the machine.
- When a step's outcome is unknown, establish what actually happened
  before repeating it, and never repeat a power cycle blind.

## 3. Treat repeats as a problem, not an incident

- Treat a second or third outage of the same kind in a day as a
  problem with a record, not as isolated incidents. Keep one timeline
  of channel and alternate-lane results, uptime, gateway evidence,
  other clients on the same node, what recovered it, and what was
  tried and did not cure it.
- Investigate the cause even when the machine recovers on its own.
  Self-recovery is an outcome, not a root cause, and closing on it
  leaves the next outage unexplained.
- Report the headline first in every outage update: whether the
  machine is up, down, or unknown; the fault layer the evidence
  supports; the ladder step taken; how recovery was verified; and the
  one step that needs the owner's hands when there is one.

## 4. Audit a Mac without launching what you are inspecting

- Take the running app and process list first, from a source that
  only reads state, before addressing any individual app. An app
  absent from that list has no windows or tabs to audit, and that
  absence is the finding.
- Address only apps the running list confirms are already running. On
  macOS, an AppleScript or JavaScript-for-Automation `tell
  application` block launches an app that is not running — so telling
  an absent browser to count its windows creates the empty window the
  audit then has to clean up.
- Apply the same gate to every inspection route that can start what
  it inspects, including opening an app to see whether it has windows
  and opening a URL or file to see which app handles it. When the
  only route to a detail would launch the app, report that detail as
  not checked rather than launching it for an audit.
- Treat any app an audit launches by accident as agent-created waste.
  Close only the instance or window the audit created, when closing
  it cannot touch the owner's work, and verify by re-reading the
  running list. If the machine or lane drops before that read-back,
  report the closure as unknown and hand the cleanup to the next run
  instead of calling it closed.
- Report audit side effects separately from audit findings, naming
  what was not running before, what the audit launched, and whether
  its removal was verified. A cleanup report that hides waste the
  audit itself created overstates the state it left behind.

## 5. Park machines: verify by the app's own read-back

On a machine running a native park app (`<PARK-APP>`), the park is
verified by the app itself, not by remote observation:

- Read `<PARK-STATUS-FILE>` (on `<PARK-MACHINE>`, over the SSH lane).
  A park is VERIFIED when a fresh status shows parked and fullscreen
  (whether the committing action reports "already parked" or
  "parked" on its tick) AND `<PARK-LOG>` carries the matching parked
  line, with its style-mask read-back confirming fullscreen, from the
  app's guarded commit.
- A status meaning "fullscreen in a background Space" is reported as
  exactly that, not as a clean park.
- Do NOT drive a park-app machine's park remotely: no fullscreen
  keystrokes, no window binding, no browser steps. To force a park,
  drop the app's trigger file; to hold one off, keep a fresh hold
  file in place. (Set both filenames locally.)
- The browser-host procedure below applies only to machines NOT yet
  running the park app.

## 6. Bind and observe before fullscreen (browser-host machines only)

- Read `<BOARD-FILE>` for the machine and claim it on the board
  before the first device call, following the machine activity sweep
  playbook.
- Use the designated park-host browser on never-saver machines that
  do not run the park app (reference setup: Safari). Leave the
  owner's personal browser and the agent's work browser alone;
  neither is the park host.
- Bind the host-browser window that holds the park tab and observe it
  rendering the park page before any fullscreen command. A bound
  window seen rendering is the only machine-side evidence a park
  attempt can build on.
- Send the fullscreen key only when the bound target is that browser
  window itself. A fullscreen key sent while another app's window is
  bound can fullscreen the wrong window instead.
- Treat the park as machine-verified only when the fullscreen command
  from that bound window produced the system's "press and hold esc"
  fullscreen banner. The owner's own on-screen confirmation also
  verifies a park.

## 7. Clear browser chrome before calling it parked

- Fullscreen plus the correct selected tab is NOT a park when browser
  chrome covers the page. A focused address/search field can drop a
  start-page menu over the page, and that overlay survives
  fullscreen; the sidebar can likewise sit over a windowed park. The
  overlay text is browser chrome, never park-page content — check by
  searching the generated park page source (0 hits settles it).
- Dismiss a focused address bar with Escape, or click the park page
  itself, then re-observe: the focused element should be the web
  area, not the text field. Hide the sidebar when it is visible. The
  View menu item names the action available: "Hide Sidebar" means it
  is showing; "Show Sidebar" means it is already hidden.
- Read the fullscreen state BEFORE sending any fullscreen key: if the
  View menu already reads "Exit Full Screen," the window is already
  fullscreen and the fullscreen key would exit it. In that state,
  clear the chrome, leave the park in place, and verify by the
  owner's on-screen confirmation only.
- An already-parked check therefore has five parts: correct park tab
  for THIS machine selected; page visibly rendering; window
  fullscreen; address bar not focused with no dropdown showing; and
  sidebar hidden. Any missing part is "not parked" — or, for
  chrome-only defects on an otherwise parked machine, a
  clear-in-place repair, not a re-park.

## 8. Recover a window the channel cannot see

- Treat an empty window list from the control channel as no
  information — never as proof of a park and never as proof that no
  window exists. The same empty result matches a windowless app and a
  fullscreen window sitting in a Space the screen is not showing.
- Click the host browser's icon when a park window will not bind, to
  see whether surfacing it brings its Space or window into view,
  including a fullscreen window sitting in an unshown Space. This
  deliberate surfacing belongs to park recovery, not to an audit,
  where the non-launching gate above applies.
- Retry the bind and the observation after the icon click. If the
  window still cannot be bound and observed, stop the attempt rather
  than sending keys blind.
- Stand down from the park attempt when the machine is claimed by
  another chat, on a call or meeting, or showing a password,
  authentication, or installer prompt. When the machine reads
  offline, leave parking alone and follow the recovery ladder above.

## 9. Report the park state honestly

- Report a park as verified only with its basis named: the park app's
  fresh status and matching log line on a park-app machine; the bound
  window observed rendering plus the esc banner on a browser-host
  machine; or the owner confirming it on screen.
- Report every other outcome as unverified, naming what was actually
  seen — an empty window list, a window that would not bind. Never
  shorten "unverified" to "parked" in a summary, a scheduled report,
  or a board release.
- Close the session by clearing the board claim with its session
  times, and leave a never-saver machine on its park tab in
  fullscreen when the park is verified.

## Working notes

- Ask the owner to look at the physical screen when a park matters
  and the channel cannot bind the window. One on-screen confirmation
  settles what repeated blind attempts cannot.
- Leave the machine unparked and report it unverified rather than
  retrying fullscreen keys against unbound targets, because a
  misrouted key can fullscreen the wrong app and darken its capture.

*Prevents:* machines reported down on a channel fault; recovery steps
reported running that never started; audits that manufacture the
windows they then clean up; and "parked" reports resting on no
evidence at all.
