# Scoped Account Search — Search the Account the Item Belongs To, or Say You Couldn't

## When this applies

- Any inbox search, watch run, or "did anything arrive?" verdict in a
  setup with more than one mailbox.
- A watch or check keyed to a label, filter, or folder.
- A question that defines a set — "did any of yesterday's sends get
  replies?" — where the answer depends on enumerating the set first.
- Claiming that a reply watch will catch replies to mail just sent.

## Why

Search tools have defaults, and defaults fail silently. In the
reference setup, checks repeatedly produced confident verdicts from
the wrong place: a "nothing arrived" report drawn from a default
mailbox when the item belonged to another account; a label-keyed
watch that missed mail sitting unlabeled in the same inbox; a reply
count answered from a salient earlier batch instead of the batch the
question actually named; and a reply watch declared "in place" that
did not cover the recipients of the newest sends at all. None of
these looked like errors — each returned a clean, empty, plausible
result. This playbook makes every search carry its scope with it:
the account named, the second sweep run, the set enumerated, the
coverage proven — and a failed check reported as failed.

## Step 1 — Name the account before searching

1. **Identify the exact account the item belongs to** before running
   any search, from the account named in the task, watch, or protocol
   that owns the item.
2. **Treat a default-account result as unscoped** until you confirm
   it is the account the item belongs to. A default search can
   silently land in a different mailbox.
3. **State the account you searched alongside any result you
   report**, so a "nothing found" claim can be checked against the
   account it was made from.

## Step 2 — Search that account explicitly

1. **Query the named account explicitly** rather than relying on
   whichever mailbox a default search opens.
2. **Search each relevant account separately** when an item could
   land in more than one, and keep the results separate instead of
   merging them into one verdict.
3. **Base a "nothing arrived / nothing missed" claim only on the
   explicit search** of the account the item belongs to. Pair the
   report with the search terms and time range used — a scoped
   account searched with a narrow query can still miss the item.

## Step 3 — Sweep beyond the label

1. **Treat a label or filter as a routing aid, not a completeness
   guarantee.** Mail can reach the primary inbox without the label a
   watch keys on.
2. **Run a second sweep** whenever a watch, verdict, or inbox check
   is keyed to one label: sweep the unlabeled primary inbox for the
   same class of mail, same account, same recent time range, and
   evaluate every item the second sweep returns.
3. **Never report "nothing new" from the label query alone** when
   the unlabeled sweep has not run.
4. **Never mark mail a check touches as read** — not the label
   query's results and not the sweep's. A check's deduplication is
   the watch's seen-state; the mailbox's read state belongs to the
   owner, and other checks (the read-evidence check, for one) treat
   it as proof the owner read the item. A check that sets it has
   manufactured its own evidence.
5. **Carry both queries and their results into the watch report**,
   so a later reader can see both ran. Report time-sensitive mail
   from either sweep first, with its deadline named.
6. **Bake the second sweep into the watch definition** when the
   watch recurs, so every future run starts with both queries
   instead of rediscovering the gap.

## Step 4 — Enumerate the exact set before answering

When a question defines its set by a time window, a batch, or a
sender/recipient group:

1. **List the members of that set** from the send record or the Sent
   folder, with their times, *before* checking for replies.
2. **Count the members and check each one**, rather than answering
   from a salient earlier batch on the same topic.
3. **Check for a reply to each member in every mailbox it could land
   in** — including a mailbox that was only copied, and a mailbox a
   reply could reach alone.
4. **State the count and name the members in the answer**, so a wrong
   set is visible at a glance instead of hidden behind a summary.
5. **Treat a disputed count as a set error first.** Re-enumerate from
   the send record and lead the correction with the members the first
   answer missed or wrongly included.

## Step 5 — Prove a reply watch covers new sends before claiming it

1. **Read the watch definition** before saying a watch will catch
   replies to mail just sent, and compare its sender, domain, and
   account list against *every recipient of the new sends*.
2. **Treat each new recipient or domain as a scope change.** A watch
   built for earlier sends does not cover a new address by sharing a
   topic or a project.
3. **Add every missing sender, domain, and bounce route** to the
   watch — in each mailbox a reply could land in alone — before
   reporting the coverage as in place. Add a sender by address; add
   a domain only when it is the sending organization's own domain —
   never a consumer mail provider's domain, which would match
   unrelated mail from anyone.
4. **Verify by reading the updated definition back**, and name its
   next run. Until that read-back passes, report the coverage as
   **not yet in place**, not as a promise.

## Step 6 — Report a failed check as a failed check

1. **Report the check as not verified** when the explicit account
   query fails or the named account cannot be reached. Never
   substitute a result from another mailbox.
2. **Never read unrelated mail in a substitute mailbox as evidence**
   that the intended inbox is empty. An empty result from the wrong
   place is not a result.
3. **Carry the unverified state into the watch report, close-out, or
   verdict in plain words**, and retry the explicit query on the next
   run rather than closing the item.

## Standing improvement

Add the named account to the watch or protocol definition itself when
a check recurs, so every future run starts scoped instead of
rediscovering the account.

## What this prevents / failure modes

- **Prevents:** "nothing arrived" verdicts from the wrong mailbox;
  label-keyed watches blind to unlabeled mail; set questions answered
  from the wrong batch; reply watches claimed as covering sends they
  never listed; failed queries laundered into empty inboxes.
- **Failure mode to avoid:** scoping the first search and letting
  later steps drift — the follow-up lookup, the reply check, the
  verification read all inherit the same account or the verdict does
  not. (See `explicit-account-send-gate` for the send-side version of
  the same discipline.)
