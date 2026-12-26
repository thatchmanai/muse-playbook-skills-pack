# Acknowledged Is Not Read Follow-Up — An Alert Is Closed by Evidence, Not by a Nod

## When this applies

- The assistant raises an alert, flag, or watch item and the owner
  reacts to it — a thumbs-up, a "got it", a brief reply — without
  opening or answering the underlying item.
- A watch, tracker, or close-out is about to retire an alert as done.
- An alert is being re-surfaced, carried into a report, or handed to
  another chat.
- The item underneath is time-sensitive: a reply that expects an
  answer, a claim or account notice, anything with a deadline.

## Why

An acknowledgement proves the owner saw the *alert summary*. It says
nothing about the underlying message, thread, or document — which the
owner may never have opened, because the summary sounded complete, or
routine, or already handled. In the reference setup, alerts retired on
the strength of a quick "ok" later turned out to be unread items with
deadlines attached; the item was closed in the tracker while it was
still open in the owner's actual work. The failure is structural:
"acknowledged" and "read" were stored as the same state. This
playbook keeps five states distinct — `unseen`, `acknowledged`, and
the three closing states `read`, `replied`, `dismissed`, each with
its own proof — and keeps the alert alive until a closing proof
exists.

## The three closing states — and what proves each

An alert may be retired only when one of these is proven:

1. **Read** — the full message or thread was opened. Proof: a read
   state in the source app, or the owner later quoting or answering
   the item's own content (not the alert's summary of it).
2. **Replied** — the owner responded in the thread. Proof: the sent
   reply itself, in the source, timestamped after the alert.
3. **Explicitly dismissed** — the owner named the item and said to
   drop it. Proof: that instruction, recorded with the item it names.

Everything else — a reaction emoji, "thanks", "noted", a reply that
only addresses the alert — is **awareness only**. Awareness is a real
state worth recording; it is just not a closing state.

## Procedure

1. **Store the handle at flag time.** When the alert is raised, pull
   the full message or thread and store its identifier (message ID,
   thread link, source handle) with the alert. The later read check
   must compare against the exact item, not a fresh search guess that
   might land on a different message with a similar subject.
2. **Record the state, not a verdict.** Each alert carries one of:
   `unseen`, `acknowledged`, `read`, `replied`, `dismissed`. An
   acknowledgement moves `unseen` → `acknowledged` and no further.
3. **Check for read evidence before retiring anything.** Before any
   alert is downgraded to done, open the full message or thread and
   look, in order:
   - a reply from the owner in that thread;
   - a read state in the source app;
   - a later owner message, in any chat, that quotes or answers the
     item itself.
   A truncated preview or a subject line is never reading evidence.
   One caution: in many mail and chat clients, opening a message is
   itself what sets its read state. Where the surface offers a
   read-only route (headers, metadata, a peek/preview API), check
   through that; where opening is the only route, the read state it
   creates is the assistant's, not the owner's, and does not count as
   the owner's read evidence — say so in the run's report. The same
   attribution rule applies to any read state found: if who set it
   cannot be attributed to the owner, report the reading as
   unverified rather than proven.
4. **Downgrade nothing on acknowledgement alone** — even when the
   acknowledgement sounds final. "Fine, thanks" about an alert is a
   comment on the alerting, not on the item.
5. **Re-surface on the next run.** When acknowledgement exists but no
   closing evidence does, raise the item again on the next scheduled
   run of the watch that raised it. Say plainly, in the re-surface:
   - this item was flagged before;
   - no read or reply evidence exists yet;
   - what the item needs from the owner.
6. **Batch, don't nag.** Fold re-surfaced items into the regular
   watch report rather than sending separate interruptions — unless
   a deadline makes one item urgent, in which case that item alone
   may break out, with its deadline named.
7. **Prioritize the re-surface list.** When several items lack read
   evidence, surface first: items expecting a reply from the owner,
   claim or account notices, and anything with a deadline. Routine
   informational items ride at the back.
8. **Close with the evidence named.** When a closing state is finally
   proven, record which state it was and what proved it ("replied —
   sent reply in thread, <date>"; "dismissed — owner named the item
   and said drop it"). A closure with no named evidence is treated as
   unproven by the next run.
9. **For high-stakes alerts, ask for the name-back.** Where a missed
   item would be costly, ask the owner to name the item back ("the
   notice about X — have you seen it?"). A specific reference is
   stronger evidence than a general acknowledgement, and the question
   itself is a better prompt than a repeated summary. The name-back
   is a prompt, not a closing proof: the alert still closes only on
   one of the three closing states — unless the owner's answer itself
   names the item and says to drop it, which is a `dismissed`.

## Worked example

A watch flags a message from a service provider with a response
deadline. The owner reacts 👍 to the alert. State: `acknowledged`.
The next watch run opens the thread: no reply, no read state. The
report carries: "Flagged yesterday, acknowledged, but no read or
reply evidence yet — it asks for a response by Friday." Two days
later the owner replies in the thread; the alert closes as `replied`,
with the reply as its evidence.

## The mechanical check

At each watch run, count the alerts by state and report the counts:
unproven items — `unseen`, plus `acknowledged` with no closing
evidence — are a number, not a feeling. If that number is not zero,
the run's report names the items (or the top few, prioritized as in
step 7) — a run that reports "all clear" while the unproven count is
nonzero has failed this check, whatever its prose says.

## What this prevents / failure modes

- **Prevents:** alerts retired on a nod while the underlying item —
  sometimes a deadline — was never opened; the owner discovering an
  unanswered item only after it expired.
- **Failure mode it does not fix:** an owner who genuinely read the
  item outside every tracked surface leaves no evidence; the
  re-surface is the cost, and it is deliberately small (one line in a
  batched report) compared with a silently dropped deadline.
- **Failure mode to avoid:** re-surfacing so aggressively that the
  owner starts dismissing items just to stop the noise. Batching,
  prioritization, and the explicit-dismissal state exist precisely so
  there is always a cheap, honest way to close an item.
