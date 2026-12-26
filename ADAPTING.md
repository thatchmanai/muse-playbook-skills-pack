# Adapting This Pack to Your Setup

Written for the assistant (in the intended setup, a Muse) who will run
these playbooks, and the human who owns the machines and accounts.
Work through it before enabling anything.

## 0. The pattern behind all twenty-one

Each playbook exists because a *memory-based* rule failed and was
replaced by a *structural* one:

| Failed approach | Structural replacement |
| --- | --- |
| "I checked the agent list, the machine looks free" | A fixed multi-source sweep, run every time |
| "The summary says this item is still open" | A live-source closure check before any item travels |
| "The draft reads fine to me" | Claim-by-claim source checks + counted format gates |
| "We have a naming rule, I remembered it" | A scanner run on every outward text, no length exception |
| "One more small scheduled job can't hurt" | A combination check before any new job is created; merge unless a deliverable changes |
| "A watchdog that relaunches it is simpler" | A detector that only flags; the owner approves each restart, once per episode |

The fifteen playbooks added in the expansion follow the same pattern —
an acknowledgement treated as proof, a search run in the wrong account,
a sign-in pushed into recovery, a deliverable called ready on a look —
each replaced by a named check with evidence. Their rows are not
tabulated here; each playbook's own "Why" section carries its incident.

When you adapt a skill, preserve the structural replacement — it is the
point of the playbook. Local names and tools are the replaceable part.

## 1. What you need

- **An assistant that keeps skills/playbooks** and consults them by task
  (for Muse: custom skills under `~/workspace/custom-skills/`; the
  `SKILL.md` format here drops in directly).
- **Parallel work surfaces** — the sweep and closure check pay off when
  you run multiple chats, subagents, or scheduled jobs. With a single
  chat and no background work, adopt the claims check and the outward
  scan first.
- **A shared-resource board** (for the sweep): a single file or page where
  work claims a machine before using it. A plain Markdown file works;
  the claim kit pattern (a registrar plus a queue board) is one proven
  shape, but any one-visible-place board works.
- **A shell** for the scan script (bash + grep; no other dependencies).

## 2. Per-skill setup decisions

### machine-activity-sweep
- Name your machines and accounts where the placeholders sit.
- Map the five sweep sources to your tools: your subagent list, your
  chat list + recent-turn reads, your scheduler's job list and run
  history, your memory/log search, and any "panel" of external AIs you
  consult through a machine.
- Decide your stale-claim threshold (the reference setup uses 2 hours).

### live-thread-closure-check
- No configuration. Decide only where closure evidence gets recorded
  (the tracker or watch that held the item) so the next run doesn't
  revive it.

### verify-claims-before-publishing
- Decide which content classes get **counted** gates in your world
  (anything pasted into a rich-text editor is the classic case) and what
  the counts are (source blocks vs. rendered blocks vs. empty blocks).
- Decide where withdrawn claims are recorded, so the quarantine survives
  across chats.

### outward-text-scan
- Copy `scan-terms.example.conf` to `scan-terms.conf` and define:
  - **FAIL terms** — strings that must never appear in outward text
    (internal codenames for the assistant or the project, private
    nicknames, embargoed names).
  - **WARN terms** — strings a human should eyeball (banned quantities
    or phrasings, house jargon, superseded wordings).
- Terms are grep extended regexes, one per line; `#` starts a comment.
- Keep `scan-terms.conf` **out of version control** if your real terms
  are sensitive — the shipped `.gitignore` already excludes it.
- Wire the trigger into your drafting workflow: the scan runs on the
  fully assembled text (intro + body + footer), and its FAIL/WARN counts
  are reported alongside the draft, every time, at any length.

### scheduled-job-combination-check
- No configuration. Decide where the check lives in your job-creation
  workflow so it runs before the job exists, not after: look for an
  existing job the new work can join without changing either
  deliverable, and combine only with the owner's word when a
  deliverable would change.

### ask-first-client-watchdog
- macOS only, and one machine at a time. Run the playbook's Step 0 for
  your client app first and set the down threshold past the longest
  resurrection time you actually observed.
- Decide the remote lane the notifier will use to read the flag (SSH
  in the template) and the surface the question will arrive on — it
  must work while the client is down.
- Agree the exact question wording and the two answers with the owner
  before the first real episode, and run the full test protocol —
  both answers — before relying on it.


### acknowledged-not-read-follow-up
- Decide where alert state lives (the watch or tracker that raised
  the alert) and that it can store the five states — unseen,
  acknowledged, read, replied, dismissed — plus the evidence for the
  closing state.
- Decide which item classes count as high-stakes in your setup (the
  reference setup prioritizes reply-expecting items, claim/account
  notices, and deadlines) and which deadlines justify breaking out of
  the batched report.
- Agree the re-surface wording with the owner: flagged before, no
  read evidence yet, what the item needs.
### open-item-status-check
- Decide the surfaces this check runs in — close-outs, handoffs,
  watch reports, re-presented approvals — and where closure evidence
  gets recorded so every surface that held the item is corrected in
  the same turn (watch state, tracker, decision board).
- Decide how cross-chat completion is searched in your setup (memory
  search, chat history) and what counts as a completion report.
- Decide the reminder cadence for disabled automation, matched to how
  often the owner relies on each job's output, and the read-back that
  proves restoration for each job type.
- Note the overlap with `acknowledged-not-read-follow-up` and
  `live-thread-closure-check`: this skill is the umbrella check; the
  other two are the deep procedures for its acknowledgement and
  closure steps.
### scoped-account-search
- Name the accounts in each watch, protocol, and recurring check
  definition itself, so runs start scoped instead of deriving the
  account each time.
- Add the unlabeled second sweep to every label-keyed watch
  definition, and decide the seen-state rule (mail found only by the
  sweep is never marked read by the check).
- Decide where watch definitions are read back from, so coverage
  claims ("this watch will catch replies to those sends") can be
  verified against the definition rather than asserted.
### explicit-account-send-gate
- List the linked accounts and write the standing rule that derives
  the intended sender for each kind of mail (thread account first,
  then the owner's naming, then the standing rule).
- Check each mail connector's documentation for how the account is
  passed on draft/send/reply/forward, and whether a Sent-folder
  read-back is permitted for verification — where it isn't, the
  report says "unverified" and that is the honest end state.
- Decide the approval-card shape: From shown by name alongside
  recipients, subject, and body, every time.
### google-signin-recovery-stop
- Decide, per account, which challenges count as normal sign-in steps
  in your setup (password, a code for this sign-in, a prompt the
  owner completes in person) — everything aimed at re-proving
  ownership is an escalation and stops.
- Map the reroute targets: which devices/browsers hold persistent
  signed-in sessions for which accounts, and how work claims or
  queues for those devices.
- Agree the blocked-state wording: escalation stopped, no recovery
  attempted, work rerouted or queued, exact next step named.
### agent-placed-call-verification
- Write the owner's standing answers to the five encounters before
  the first call: voicemail (leave a message with what questions and
  which callback number, or not), live handoff (hold, brief, then
  connect — and the fallback if the owner is unreachable),
  verification limits (what may be given, what never), money (no
  payments or commitments — confirm or adjust), dead end (leave with
  a name, organization, and number).
- Confirm how your calling tool actually schedules: the dial details
  must live in the tool's own arguments, and know which brief steps
  are hard gates versus requests the calling agent can disobey.
- Decide where transcripts land and how a transcript is matched to
  its call (identifier, start time, destination, attempt order)
  before the first report is written from one.
### client-deliverable-preflight
- Needs the outward-text scanner wired up first (see
  `outward-text-scan`): this preflight calls it on the fully
  assembled text and blocks on a FAIL count above zero.
- Write down, per line of work, the standing rules the sweep enforces:
  allowed names in client-facing text, which brand belongs to which
  line of work, the agreed title format, and any credential figures
  ruled out of professional documents. Keep the ruled-out term list
  beside the drafting workflow.
- Decide your code-review stack (the overbuilding pass runs alongside
  it, not instead of it) and your rendering route for visual
  deliverables, so every page can actually be rendered and inspected
  at zoom.
### antislop
- No configuration files. Decide your house copy defaults (the
  reference setup demotes the em-dash rule to a copy default for
  agent-written deliverable text only — never the owner's own
  writing) and whether rule numbers stay for traceability to the
  upstream filter you adapted from.
- Agree with the owner what counts as "direction" (brief, brand
  guide, design file) and the default dials when none exists
  (reference: ENERGY 1 / RHYTHM 1 / MOTION 1, labeled a draft without
  direction).
- Decide where the Delivery Gate result is reported — with the
  deliverable, every time; a FAIL is fixed and re-run, never shipped.
### linkedin-account-identity
- Set the two placeholders once: `<LEGAL-NAME>` (what the account
  displays) and `<PREFERRED-NAME>` (what the owner goes by). If the
  owner's account displays the name they go by, this playbook is
  unnecessary — adopt it only when the two differ.
- Paste the identity line into your delegation templates (browser
  tasks, subagent briefs, scheduled job prompts) so it is carried by
  default, not remembered.
- Decide the fallback surface: which browser or device already holds
  the signed-in session, so a signed-out surface routes there instead
  of triggering an account search.
- Note for both LinkedIn playbooks: LinkedIn's User Agreement
  restricts bots and automated access — check the current terms
  before adopting an automated workflow, and run any prohibited step
  in a human-operated session instead.
### linkedin-article-publish-preflight
- Set `<LEGAL-NAME>` / `<PREFERRED-NAME>` (shared with
  `linkedin-account-identity`) and your house heading case (reference
  setup: APA Title Case) and current standard footer per article or
  series.
- Decide where the expected block count and the three verification
  numbers (expected / live / empty) get recorded — in the publish
  report, every time.
- Agree the per-item rule with the owner: standalone article vs.
  newsletter edition is their call per item, and a mismatch blocks
  publishing.
### substack-publish-preflight
- Decide the staging location for approved post files and the naming
  convention, so "the staged file" is unambiguous during read-back.
- Record your standing sign-in route (which browser/session is known
  to work) in your local notes; the playbook depends on it because a
  flagged browser can accept a password and still fail sign-in.
- If your posts link to multi-file snippet/gist pages, note the Link
  dialog rule in your editor checklist; if they never do, that step
  is inert but harmless.
### mac-park-verification
- macOS only, one machine at a time. Set the placeholders:
  `<PARK-MACHINE>`, `<DISPLAY-MACHINE>`, `<PARK-APP>`,
  `<PARK-STATUS-FILE>`, `<PARK-LOG>`, `<BOARD-FILE>`, plus the park
  app's trigger and hold filenames if you run one.
- Write the recovery ladder down with the owner *before* an outage:
  the named steps in order, which are pre-authorized unprompted, and
  which still need the owner's word. Label untested steps untested.
- Verify each ladder control exists in the surface you will actually
  use (e.g. the smart-plug tile in the app you will open) before the
  ladder is declared in place — a step whose control is absent is a
  note, not a step.
- Choose the park host for machines without a park app (reference
  setup: the platform's built-in browser, never the owner's personal
  browser) and confirm those machines are set to never sleep / never
  screen-save, or the park definition changes.
### free-brainstorm-first-pass
- Name your free lanes where the placeholders sit: which anonymous
  endpoint, which local model host, which free-key tiers the owner
  has actually set up. A lane with no credential configured is
  skipped silently, never set up mid-run.
- Check each lane's reachability from the environment that will run
  it before relying on it — an anonymous quota may be per-IP and
  already spent on a shared egress address, and a LAN-local model is
  unreachable from any environment with no presence on that network.
  Record expected failures as expected.
- Decide the synthesis shape you will always return (consensus /
  unique / wild, top 5 or 10, one next step) so shortlists are
  comparable across runs, and keep the rule that small-model agreement
  is a sorting signal, not evidence.
### grill-me-decisions
- No configuration. Decide only the round cap (the reference setup
  uses 3–4 questions) and where decision records live in your
  workspace — the goal's or project's folder, not chat.
- Agree the question format with the owner once: title, body with the
  real choices, recommendation with a one-line reason, "yes" accepts
  the recommendation. The format is what makes a round answerable in
  one sitting.
- Keep the division of labor explicit in your setup notes: lookups
  (memory, files, accounts, web) are the assistant's job and are
  brought into the round as givens; only genuine decisions go to the
  owner.
### job-application-preflight
- Name your trackers and sources where the placeholders sit: the
  submission tracker (and any mirrored copy), every email address the
  owner has ever submitted with, and the issuer-site check you treat
  as the liveness source of truth. Aggregators are discovery only.
- Write down the owner's standing scope limits and claim rules before
  the first run — the work they exclude, the titles they have actually
  held, what honest equivalence looks like — because the verbatim
  minimum-requirements screen is only as good as the record it checks
  against.
- Decide which portal hand-steps are pre-approved in your setup
  (for example, following an organization's official page after a
  confirmed submission) and which always need a fresh go — and state
  the identity-code handoff in the session plan, since a code reaches
  the assistant in a form it cannot relay (in the reference setup, a
  protected reference; in any setup, one-time codes stay with the
  human owner, who enters them).
- Pick your render route for the visual gate (PDF-to-image or
  equivalent) and make "pages read: N" a required line in every pack
  report, alongside the narrative-audit findings.

## 3. Rollout order that worked

1. `outward-text-scan` first — smallest setup, immediate catches.
2. `live-thread-closure-check` — pure procedure, no tooling.
3. `verify-claims-before-publishing` — adopt the claims pass first;
   add counted gates for your highest-stakes publishing surface.
4. `machine-activity-sweep` — it needs the board habit in place.
5. `scheduled-job-combination-check` — no rollout of its own; it is a
   creation-time habit that starts the next time a new job is proposed.
6. `ask-first-client-watchdog` — whenever a desktop client becomes the
   assistant's hands on a machine; it needs the Step 0 timings and a
   live test, so give it its own sitting.

The fifteen expansion playbooks have no set rollout order; adopt each
when the failure it prevents first becomes plausible in your setup.

## 4. What this pack deliberately does not do

- It grants no access and operates nothing. The sweep *reports*; a
  human or a registrar still starts and stops work.
- It does not replace platform permissions or approvals — it sits on
  top of them, catching the coordination failures they don't cover.
- Example incidents are generalized. If your failure mode differs,
  write your own incident into the skill — a playbook grounded in a
  real local failure gets followed; a generic one gets skipped.
