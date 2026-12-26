# Muse Playbook Skills Pack

Twenty-one working playbooks, generalized from a production setup where
one assistant runs many parallel chats, scheduled jobs, and subagents
against shared machines and accounts — and kept re-learning the same
lessons the hard way until each one became a written procedure —
most with a mechanical check.

These are **skills**: short procedural documents an AI assistant reads and
follows. They are written for Meta's Muse, whose skills live as `SKILL.md`
files, but the procedures themselves are assistant-agnostic — any agent
that can read a checklist and call tools can run them. See `ADAPTING.md`
for how to wire them into your setup. (An independent publication;
not affiliated with or endorsed by Meta.)

## The twenty-one playbooks

### 1. `machine-activity-sweep` — never miss work running on your machines

When work is spread across parallel chats, background agents, and
scheduled jobs, no single list shows everything that is currently driving
a shared computer. The obvious check — the subagent list — misses
a common case: a chat's own agent holding a control session. This
playbook replaces the guess with a fixed multi-source sweep, an
attribution rule ("not me in this chat" is never an acceptable first
answer), and a stop/resume relay protocol.

*Prevents:* telling the owner a machine is free while another of their
chats is using it; colliding sessions on one machine.

### 2. `live-thread-closure-check` — a cache is not proof an item is open

Summaries, memory notes, and watch state files all go stale the moment
the underlying thread moves. This playbook requires checking the live
source (who spoke last, whether the ask was already fulfilled, whether
the newest message is just a thank-you) before carrying an "open item"
into a new chat, a report, or a drafted reply.

*Prevents:* re-surfacing handled items, drafting replies to closed
threads, and making the owner re-triage finished business.

### 3. `verify-claims-before-publishing` — check claims against a primary source

AI-generated syntheses happily carry invented handles, prices, and terms
forward as facts. This playbook requires extracting the factual claims in
anything about to be stated or published, checking each against a primary
source (a live check, the original message, the governing document),
quarantining withdrawn claims so they never reappear, and — for rendered
or pasted content — replacing visual "looks right" checks with **counted**
checks that produce numbers in the verification report.

*Prevents:* confident wrong answers, stale summaries presented as current,
and paste/format corruption passing an eyeball review.

### 4. `outward-text-scan` — a mechanical gate for text other people will read

Style rules fail exactly where they're needed most: short texts, written
quickly, that "don't need the full preflight." This playbook makes the
gate structural instead of mnemonic — every outward text, any length, is
assembled in full (intro + body + footer) and run through a small script
that counts blocked and flagged terms from a config file you define
(internal codenames, banned phrasings, house jargon). The draft may not
be presented as ready while a FAIL term is present.

*Prevents:* internal names and jargon leaking into client email, and
"we have a rule about that" being the only enforcement.

### 5. `scheduled-job-combination-check` — combine before you create

Every scheduled job looks cheap alone; the fleet is what costs, because
each run pays a fixed agent overhead on every fire. This playbook makes
the check happen at creation time: before adding a job, see whether it
can ride inside an existing one — as a section, a gated cadence section,
a folded snapshot, or a shared session — and combine whenever neither
job's deliverable changes. Deliverable is defined mechanically (same
checks, same routing, same silence and alert rules, separate state, and
timing that still serves the work), and the playbook names the cases
that must stay separate: escalation ladders, deliberate time gaps,
independent failure domains, and zero-cost free riders that would save
nothing.

*Prevents:* a scheduled fleet that quietly grows until background jobs,
not interactive work, consume the usage budget.

### 6. `ask-first-client-watchdog` — the watchdog detects; only the owner starts

If the assistant works through a desktop client app, a watchdog that
relaunches the app whenever it exits will eventually undo the owner's
deliberate close — mid-presentation, say — and on macOS it may be
redundant anyway, because some clients register to be resurrected by
the platform — check yours first. This playbook checks that platform behavior first, then builds
the watchdog the other way around: a detector that raises a flag past
the resurrection window, a notifier that asks the owner once per episode
("closed or crashed — would you like me to restart it?"), and a start
that happens only on the owner's yes. Ships with the detector
script, LaunchAgent plist, and notifier templates.

*Prevents:* automation overriding the owner's deliberate close; a dead
client going unnoticed for hours; repeated nagging about one outage.


### 7. `acknowledged-not-read-follow-up` — an alert is closed by evidence, not by a nod

An acknowledgement proves the owner saw the alert summary; it says
nothing about the underlying message, which may never have been
opened. This playbook keeps three closing states — read, replied,
explicitly dismissed — each with its own proof, stores the item's
handle at flag time so the later check compares against the exact
message, and re-surfaces unproven items on the watch's next run,
batched and prioritized, until real evidence appears.

*Prevents:* alerts retired on a "got it" while the underlying item —
sometimes a deadline — was never read.

### 8. `open-item-status-check` — verify against the live source before an item travels

Every tracker, summary, and watch state is a cache, and caches go
stale the moment the thread moves. This playbook checks the live
source at six points: live-source verification before anything
travels, a closure check (who spoke last, was it
answered, was it fulfilled), a cross-chat completion check before any
re-alert, the acknowledgement-versus-read distinction, disabled
automation kept visible as an open item until its restoration is
read back, and delivery of finished work into the chat that asked
for it — because a saved file is storage, not delivery.

*Prevents:* re-alerting items already closed elsewhere, approvals for
completed work, disabled jobs passing as healthy silence, and
finished work the owner never sees.

---

### 9. `scoped-account-search` — search the account the item belongs to, or say you couldn't

Default searches fail silently: a "nothing arrived" verdict from the
wrong mailbox, a label-keyed watch blind to unlabeled mail, a set
question answered from the wrong batch, a reply watch declared in
place that never covered the newest recipients. This playbook names
the account before searching, runs the unlabeled second sweep,
enumerates the exact set before answering, proves watch coverage by
read-back, and reports a failed check as unverified instead of
substituting another mailbox's result.

*Prevents:* confident empty-inbox verdicts that were only ever
searches of the wrong place.

### 10. `explicit-account-send-gate` — name the account, show the From, verify it after

A mail command that names no account sends from whatever the
connector's default happens to be — and the sender is the one field
nobody re-reads in a sent copy. This playbook derives the intended
account before drafting, passes it explicitly on every command in the
chain, shows the From beside the recipients at approval, and verifies
it in the Sent folder afterwards, reporting a mismatch as a
wrong-account send instead of quietly resending.

*Prevents:* mail going out from an identity the owner never chose,
and follow-up lookups that find nothing because they searched the
account the mail should have come from.

### 11. `google-signin-recovery-stop` — a recovery escalation is a stop sign

When a provider distrusts a browser, sign-in escalates into account
recovery — and an assistant that pushes through recovery screens from
that distrusted context can lock the owner out of the account the
task needed. This playbook classifies the challenge first, checks for
a connected account or an existing signed-in session before any fresh
sign-in, stops cold at an escalation, and reroutes the work to a
session that already exists, reporting the block as a stopped
escalation rather than a failed task.

*Prevents:* account lockouts caused by the assistant, and blocked
tasks misreported as empty results.

### 12. `agent-placed-call-verification` — a call is what its transcript says

Agent-placed calls fail twice over: a "scheduled" call that lived
only in a note and never dialed, and an outcome reported from a
summary or a brief instead of the call itself. This playbook locks
the dial details in the calling tool's own arguments, settles the
five predictable encounters before dialing (voicemail, live handoff,
verification limits, money, dead ends), and reports only what the
transcript matched to that specific call establishes. (Operators
must comply with the call-recording consent and AI-caller
disclosure rules that apply to their calls — see the playbook's
Legal note.)

*Prevents:* calls that never happened reported as attempted, and
wrong-type filings or silent hang-ups reported as success.

### 13. `client-deliverable-preflight` — nothing is "ready" until it passes the checks

The failures this prevents were presentation failures, not work
failures: an unrequested page shipped because the document "looked
complete," an approval card the owner couldn't identify at a glance,
a ruled-out brand surviving in a footer after a restyle. This
playbook runs every deliverable — any outward text at any length,
visuals, code-bearing packages, decision cards — through one gate:
anchor to the source request, inventory scope against it, mechanical
sweeps for ruled-out names and brands with counts, zoom inspection of
the rendered output at every junction, an overbuilding review for
code, and a glance test that names every approval's subject,
destination, route, and duration before the owner is asked to tap.

*Prevents:* unrequested pages shipping as "complete," approvals the
owner cannot identify at a glance, ruled-out names and brands leaking
into client text, and rendered defects passing a thumbnail review.

### 14. `antislop` — a filter for generic AI-looking design and copy

Generated UI rarely fails by breaking; it fails by being generic —
the same gradient, card grid, and buzzword copy everywhere, sometimes
with invented statistics and testimonials presented as real. This
playbook holds every technique to a purpose test the agent must be
able to state, bans fabrication outright (an empty section beats a
deceptive one), sets three checkable liveliness dials (ENERGY /
RHYTHM / MOTION), and closes with a four-block PASS/FAIL Delivery
Gate that reports only verification that actually happened. Familiar
conventions are explicitly not slop; unexamined defaults are.

*Prevents:* polished-looking deliverables built on invented stats and
dead controls; blanket bans that punish conventions while actual
fabrication ships; a filter so aggressive it produces the sterile
default it was meant to prevent.

### 15. `linkedin-account-identity` — the displayed name is not the name they go by

Some owners have exactly one LinkedIn account and it displays their
legal name, while everyone knows them by a preferred name. Delegated
agents kept hitting the legal-name session, concluding it was the
wrong account, and hunting for a second account that does not exist —
each fresh delegation re-deriving the same wrong stop. This playbook
fixes it structurally: the identity fact is written once, carried
verbatim into every browser task, brief, and scheduled prompt that
touches LinkedIn, and the displayed name is always compared against
the confirmed identity, never against the preferred name.

*Prevents:* delegated work stalling on a phantom second account,
sign-in problems reported for a healthy session, and the owner being
asked for credentials that do not exist.

### 16. `linkedin-article-publish-preflight` — count it, edit it once, verify it live

In the reference setup, LinkedIn publishing failed in repeatable
ways: a word split across two
paragraphs and phantom spacing that pass eyeball review, an update
from a stale editor tab republishing an old snapshot over newer
edits, an article silently attached to a newsletter, a profile-field
replacement drafted from a partial capture quietly deleting live
text. This playbook counters each mechanically: count the source
blocks before loading, edit in one fresh session and press Update
once, block publishing unless editor blocks match the source and
empty blocks equal zero, confirm the article-vs-newsletter target,
and replace profile fields only from a full live capture with an
omission list the owner approves.

*Prevents:* phantom-account stops, paste corruption and phantom
spacing passing eyeball review, stale-tab updates reverting live
edits, silent newsletter attachment, and profile edits that quietly
delete live text.

### 17. `substack-publish-preflight` — paste from a staged file, count the blocks, read it back

In the reference setup, synthetic typing into Substack's editor
dropped letters and merged paragraphs, extracted text hid blank
paragraphs so a draft full of double carriage returns "matched" its
source, and a bare link pasted as text became a full embed of the
linked page.
This playbook stages the exact approved text as a file first, enters
it by clipboard paste (never typing), inserts multi-file links
through the Link dialog, counts entered blocks *and* empty blocks in
the editor itself, and requires a full read-back against the staged
file before publishing and again on the live post.

*Prevents:* silently corrupted post text, hidden blank-paragraph
spacing shipping live, one-line links exploding into full-page
embeds, and "verified" reports based on spot checks.

### 18. `mac-park-verification` — channel offline is not machine down, and parked means read back

Three procedures for paired Macs that kept producing confident wrong
reports. First, classify before reporting: a control channel reading
offline is a statement about the channel, so cross-check an
independent lane (SSH, heartbeat, uptime) and run a pre-authorized
recovery ladder — least disruptive first, network node before
machine reboot, power cycle last, and never report a step running
before verifying its control exists. Second, audit without launching:
take the running-app list first, because addressing an app that isn't
running starts it. Third, park only on read-back: a status display
counts as parked only on the park app's own status-and-log agreement,
or a bound window observed rendering plus the fullscreen banner —
never on an empty window list.

*Prevents:* machines reported down on a channel fault; recovery steps
reported running that never started; audits that manufacture the
windows they then clean up; and "parked" reports resting on no
evidence at all.

---

### 19. `free-brainstorm-first-pass` — cheap idea volume before expensive judgment

Generation is the cheap part of brainstorming; judgment is the
expensive part. This playbook runs the generation first on free or
local lanes — an anonymous no-key endpoint, a model served on the
owner's own machine, optional free-key tiers — with one identical
prompt to every lane, then synthesizes the raw output into consensus,
unique, and wild sections and a sourced top 5–10. The expensive
consultation round then judges a shortlist instead of generating from
zero. Every lane's result is reported as what it actually was —
answered, quota-exhausted, unreachable — because a lane that wasn't
reached is "not run," never "empty."

*Prevents:* frontier budget spent on obvious first-draft volume; a
failed free lane silently replaced by an expensive session, or
reported as an empty result.

### 20. `grill-me-decisions` — interview the owner before a consequential commitment

A vague brief hides half a dozen sub-decisions the assistant will
otherwise guess at, and the guesses surface as rework. This playbook
maps the decision as a tree, works only the frontier — the questions
whose prerequisites are already settled — in rounds capped at 3–4,
and puts a recommended answer under every question, worded so "yes"
accepts it. Facts are the assistant's job to look up, never the
owner's to supply; settled questions are never re-asked. The session
closes only when the frontier is empty, with a written decision
record — decision, settled branches, glossary, deliberately not
decided, next action — saved where the work lives, and nothing is
acted on until the owner confirms the record.

*Prevents:* work built on guessed sub-decisions; a downstream guess
hardening into a premise; decisions that exist only in chat scroll
and get re-litigated next session.

### 21. `job-application-preflight` — verify before you file a high-stakes form

A submission pack can pass every text check and still be wrong in
every way that matters: the opportunity already closed at the source,
a duplicate filed under a different email address, an explicit
minimum requirement quietly passed over, a PDF whose body text sits
inside a centered header block. This playbook is a gate of mechanical
checks that runs before any high-stakes form — job, grant, licensing,
admissions — is filed: liveness verified on the issuer's own site,
duplicate search across the tracker and every address ever used,
minimum requirements extracted verbatim and checked one by one, the
identity-code handoff planned before the session starts, a
claim-level audit of the narrative text (jargon, verb ownership,
lead-paragraph framing, density), a rendered-page visual read of the
final files, and a tracker write that is read back, neighbors
included, before the submission is called logged.

*Prevents:* effort spent tailoring for a closed opportunity;
duplicate filings; inflated eligibility claims; layout faults that
extract cleanly as text; tracker entries overwriting earlier records.

## Layout

```
skills/
  machine-activity-sweep/SKILL.md
  live-thread-closure-check/SKILL.md
  verify-claims-before-publishing/SKILL.md
  outward-text-scan/SKILL.md
  outward-text-scan/scripts/outward-scan.sh      (config-driven scanner)
  outward-text-scan/scan-terms.example.conf      (example term config)
  scheduled-job-combination-check/SKILL.md
  ask-first-client-watchdog/SKILL.md
  ask-first-client-watchdog/templates/watchdog.sh            (detector)
  ask-first-client-watchdog/templates/com.example.clientwatchdog.plist
  ask-first-client-watchdog/templates/notifier-hook.sh       (notifier)
  acknowledged-not-read-follow-up/SKILL.md
  open-item-status-check/SKILL.md
  scoped-account-search/SKILL.md
  explicit-account-send-gate/SKILL.md
  google-signin-recovery-stop/SKILL.md
  agent-placed-call-verification/SKILL.md
  client-deliverable-preflight/SKILL.md
  antislop/SKILL.md
  linkedin-account-identity/SKILL.md
  linkedin-article-publish-preflight/SKILL.md
  substack-publish-preflight/SKILL.md
  mac-park-verification/SKILL.md
  free-brainstorm-first-pass/SKILL.md
  grill-me-decisions/SKILL.md
  job-application-preflight/SKILL.md
ADAPTING.md     — prerequisites, Muse wiring, per-skill setup decisions
LICENSE         — MIT
THIRD-PARTY-NOTICES.md — upstream MIT notices for the two adapted playbooks
.gitignore      — keeps your local scan-terms.conf (your real terms) out of git
```

## Quick start

1. Copy the `skills/` folders into your assistant's custom-skills
   directory (for Muse: `~/workspace/custom-skills/`).
2. Work through `ADAPTING.md` — each skill names the local decisions it
   needs (your machine names, your board file, your scan terms).
3. For the outward scan, copy `scan-terms.example.conf` to
   `scan-terms.conf`, replace the example terms with your own, and run:
   `bash skills/outward-text-scan/scripts/outward-scan.sh your-draft.txt`
4. The skills reference each other: the closure check feeds the claims
   check; the sweep guards any machine work. Adopt one at a time if you
   prefer — each stands alone.

## Honesty notes

- These are procedures, not enforcement. An assistant can still skip a
  step; the designs minimize that by making the check mechanical
  (counts, lists, named sources) rather than judgment-based.
- The incidents behind these playbooks are real — generalized from
  actual incidents in the setup these came from, with names,
  accounts, and addresses removed.
- The pack contains no credentials and no account details, and no
  personal data beyond the author's name in `LICENSE` and the public
  author names and GitHub handles in `THIRD-PARTY-NOTICES.md`.
  Example names, machines, and
  terms are placeholders — replace them with yours locally, and keep
  your real config out of any repo.

- Two skills from the working library this pack is drawn from are
  deliberately **not** in the pack: a set of validated procedures
  absorbed from a third-party product and marked private by its
  source, and an internal recovery-notes bucket that is a holding
  area for unverified local learning, not a procedure. The pack is
  the library's publishable method, not a byte-for-byte mirror of it.

## License

MIT — see `LICENSE`.
