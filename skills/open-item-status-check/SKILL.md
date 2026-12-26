# Open Item Status Check — Verify Against the Live Source Before an Item Travels

## When this applies

- An "open item" is about to be carried into a new chat, a close-out,
  a handoff summary, or a watch report.
- A watch is about to alert, re-alert, or flag something past due or
  unpaid.
- An approval or decision is about to be re-presented to the owner.
- The owner says they are waiting for updates.
- An automation the owner relies on has been deliberately disabled,
  paused, or suspended.

## Why

Every surface that tracks open items is a cache, and caches go stale
the moment the underlying thread moves. In the reference setup, the
recurring failures all had the same shape: an item the owner had
already handled in a *different* chat was re-alerted as overdue; a
finished result sat saved to a file while the owner waited in the
chat that asked for it; a deliberately disabled automation produced
silence that read as "everything normal" for its whole off period.
The common root is trusting a summary, a memory note, or a watch
state file as proof of current state. This playbook replaces the
cache with the live source at six checkpoints: live-source
verification, closure, cross-chat completion, acknowledgement,
disabled automation, and delivery.

## Check 1 — Verify against the live source first

1. **Open the live thread, inbox, chat, or record that holds the
   item** before carrying it anywhere.
2. **Treat every summary as a cache**: a handoff summary, a memory
   entry, a people file, a watch state or seen file points you to the
   source; it is never proof the item is still open.
3. **Read the newest entries in the live source**, not only the entry
   the cache was built from — a later reply or action may have closed
   the item after the cache was written.
4. **State what live source you checked, and when**, alongside any
   item you report as still open.
5. **Prefer the live source's own status fields** (connection state,
   submission state) over message wording when both exist — a status
   field settles a fulfilled ask without interpretation.

## Check 2 — Run the closure check

Before drafting a reply for an item, and in every surface that
re-surfaces open items (close-outs, cross-chat handoffs):

1. **Who spoke last?** Close the item when the owner was the last to
   speak and no unanswered ask is outstanding in either direction —
   not merely because the owner sent the most recent message: an
   owner question still awaiting the other side's answer is an open
   item, whoever spoke last.
2. **Was it already answered?** Check for an owner outbound message
   after the incoming message the item was based on; close the item
   when that outbound already answered it.
3. **Was the action already fulfilled?** A document already sent, a
   connection already made, a form already submitted — close the item
   when the live source shows it done.
4. **Is the newest message only a closing thank-you** or a casual
   exchange with no unanswered ask in it? Close the item.
5. **Keep the item open only when a specific ask remains
   unanswered** after these checks and Check 3 — and name that ask
   when you carry the item forward.
6. **Report a newly closed item as closed, with its evidence**, when
   the owner last saw it as open. Never silently drop it, and never
   silently keep it on the open list.

## Check 3 — Check across chats before re-alerting

1. **Search memory and past conversations for a closure report**
   before any watch alert, past-due or unpaid flag, or re-presented
   approval. The owner may have paid, submitted, sent, or closed the
   item in a different chat from the one holding the alert.
2. **A completion report in any chat is closure evidence** — the
   owner's own report, or a verified completion report from another
   chat — even when no confirmation message or connector record
   shows it yet.
3. **Absence is not disproof.** The absence of a confirmation email,
   a connector record, or a status change never overrides a
   completion report from another chat. Absence in one source does
   not prove presence of an open item in another.
4. **Reconcile residuals explicitly.** Compare any residual amount,
   balance, or open state in the source against the reported
   completion; when the report covers it, verify directly or report
   it as *covered and unverified* rather than alerting it as overdue.
   For money items — a payment, a balance, a bill — a completion
   report closes the item only when it matches the item it claims to
   settle (amount and period, where the item carries them). A report
   that cannot be matched stays *covered and unverified*, and the
   item stays visible: an unmatched report must not silence an
   overdue alert.
5. **Record the closure everywhere, in the same turn**: the watch
   state, the tracker, and every surface still presenting the item.
   A correction recorded only in memory leaves the watch re-alerting
   from its stale state.
6. **Retire stale approvals.** Visibly supersede approval options and
   decision cards for an item completed elsewhere, so the owner is
   never asked to approve work already done.
7. **Re-alert only on newer evidence.** An item may be raised again
   as still open only on evidence newer than the last alert — and
   name that evidence. Repeating the same alert from the same cache
   trains the owner to ignore the watch. (One exception: the
   acknowledged-but-unread alert in Check 4, whose re-raise is the
   point.)

## Check 4 — Separate acknowledgement from reading

Condensed here; the full procedure is `acknowledged-not-read-follow-up`.

1. An acknowledgement, reaction, or brief reply about an alert is
   awareness only — never proof the underlying item was read.
2. Keep the alert open until one of three states is proven: **read**,
   **replied**, or **explicitly dismissed** by the owner.
3. Open the full message or thread before retiring any alert; a
   preview or subject line is not reading evidence.
4. Re-raise the item on the next run of its watch when acknowledgement
   exists but read evidence does not, stating that plainly. Prioritize
   reply-expecting items, claim notices, and deadlines; batch the
   rest into the regular report.
5. Record which state was proven and what proved it. For a
   high-stakes alert, ask the owner to name the item back.

## Check 5 — Keep disabled automation visible

1. **Treat every deliberate disable, suspension, or pause** of a
   relied-on automation, watcher, test, or reporting job as an open
   item for its whole duration. A disabled job produces no report,
   and its silence reads as normal.
2. **Record, in the same change that disables it**: the reason, the
   owner-visible outcomes it normally produces, and the restore date
   or restore job.
3. **Schedule a plain-language reminder for the whole disabled
   period**, at a cadence matched to how often the owner relies on
   the outcome, stating what is off, why it is off, and when it
   returns.
4. **Name the disabled state in related status reports** instead of
   reporting the surrounding system as normal. Never let a fallback
   or backstop alarm stand in for the missing report.
5. **Verify restoration by reading back the live job or device
   state.** Retire the reminder only after that read-back, and report
   the restoration with its evidence.
6. **Keep the item open past its planned restore time** when
   restoration has not been verified, and re-surface it as overdue
   rather than assuming the restore job ran.

## Check 6 — Deliver completed work to its chat

1. **A result is delivered only when it appears in the chat or
   channel the work was requested in.** Saving a finished result to
   a file is storage, not delivery.
2. **Post the finished result** — in the form the owner asked for
   it — into the originating chat in the same turn the work
   completes, naming the file path alongside it when a file also
   holds the full text.
3. **When the owner says they are waiting for updates, check for
   completed-but-undelivered work before answering anything else**:
   sweep recent side chats and scheduled runs for results that were
   saved but never posted.
4. **Read a "waiting for updates" report in the context of the
   owner's own chats first**; widen it to outside message threads
   only when the owner's wording or the chat history points there.
5. **Report each recovered result with its state** — done, blocked
   (with what unblocks it), or parked (with where it lives) — so no
   finished work sits in ambiguous limbo.

## Standing habit

Run the closure and delivery checks as one batch over every open item
in a close-out or handoff: stale items and undelivered results tend
to travel together in the same cache. Pull the full thread at flag
time and store its handle with the alert, so later checks compare
against the exact item rather than a search guess.

## What this prevents / failure modes

- **Prevents:** re-alerting items the owner already closed elsewhere;
  drafting replies to threads the owner already answered; approval
  cards for completed work; disabled automation passing as a healthy
  silence; finished work filed instead of delivered.
- **Failure mode to avoid:** fixing the record in one place. A
  closure recorded only where you found it leaves every other surface
  — the watch, the tracker, the decision board — free to revive the
  item tomorrow. The check is not done until every surface that held
  the item carries the correction.
