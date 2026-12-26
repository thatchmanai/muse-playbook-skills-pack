# Google Sign-In Recovery Stop — A Recovery Escalation Is a Stop Sign, Not a Sign-In Step

## When this applies

- A browser task needs a Google sign-in and the flow stops behaving
  like a sign-in: it asks for recovery information, loops through
  identity checks, or demands proof of ownership.
- The assistant is tempted to "just get past" a challenge screen to
  reach the actual task behind it.
- Work is blocked because the only signed-in session lives somewhere
  else — another device, another browser, a connected account.

## Why

When Google distrusts a browser or device, it escalates from sign-in
into account recovery: recovery codes, recovery addresses, identity
answers. Those steps exist to protect the account, and an assistant
pushing through them from an untrusted context can lock the owner out
of the very account the task needs — converting a five-minute detour
into an account-recovery incident. In the reference setup, the
recurring pattern was an agent treating each escalation screen as one
more form to complete. The fix is a classification made *before* any
fresh sign-in is attempted, and a hard stop the moment the flow
crosses the line: the work moves to a session that already exists;
the recovery flow is never the route to it.

## Step 1 — Classify the challenge before touching it

Classification is read-only: it happens when a sign-in screen is
encountered, and it never licenses starting one. Before any fresh
sign-in is *attempted*, Step 2's existing-session check runs first —
most tasks that look like sign-in problems never need a sign-in at
all.

Distinguish two kinds of screens:

- **A normal sign-in step** — a password entry, a verification code
  sent for this sign-in, or a prompt the owner completes in person.
  These are part of signing in and may proceed through the normal,
  approved route — with the password and any code entered by the
  owner in person; the assistant never types the owner's password
  or codes.
- **A recovery escalation** — account recovery, identity-verification
  loops, or "prove this account is yours" flows, presented because
  the provider distrusts this browser or device. These are not
  sign-in steps. They are the stop condition.

Rule of thumb: if the screen is asking for something whose purpose is
to re-establish *ownership* rather than to complete *this* sign-in,
it is an escalation.

## Step 2 — Check for an existing session before any fresh sign-in

Before attempting a fresh sign-in at all, check, in order:

1. **A connected account.** Can a connector (mail, calendar, drive)
   answer the question or do the work with no browser sign-in at all?
   If yes, use it and skip the browser entirely.
2. **An existing signed-in session** on another device or in another
   browser the owner already uses. If one exists, the work routes
   there (Step 4) rather than forcing a new sign-in here.

Only if neither exists does a fresh sign-in get attempted — and it
remains under the stop rule below.

## Step 3 — Stop at the escalation

The moment a recovery escalation appears:

1. **Stop the sign-in at once.** Do not enter recovery codes,
   recovery addresses, or identity answers. Not "just this once to
   unblock the task" — the unblock is not worth the account.
2. **Close the browser task** that reached the escalation. Do not
   retry it in a new tab or a new session; a fresh attempt from the
   same distrusted context reaches the same wall and adds attempts to
   the account's history.

## Step 4 — Reroute the work, don't abandon it

1. **Move the work to a device where the owner already holds a
   signed-in session**, following that device's routing and queue
   rules (claim it properly; don't collide with work already there).
2. **Queue the work for that device** when it is busy or unavailable,
   rather than returning to the untrusted browser route. Queued is a
   state, not a failure.
3. **If no session survives anywhere**, ask the owner to complete the
   sign-in in person on their persistent device. One in-person
   sign-in there typically restores later tasks on that device until
   the session expires or needs re-authentication — it is cheaper
   than any workaround. (A persistent browser session carries
   full-account exposure: prefer scoped API/OAuth connectors where
   one exists, and use the session route where none does.)

## Step 5 — Report the block honestly

Report the outcome as what it is:

- "Sign-in escalation — stopped", naming the step where it stopped
  and the route the work was moved to (or the queue it now sits in).
- State plainly that **no recovery flow was attempted**, so the owner
  never has to guess whether the account was put at risk.
- Leave the item **open, blocked on the rerouted session**, with the
  exact next step named — never report the underlying task as failed
  or as returning nothing. The task didn't fail; its route did.

## Resuming a recovery flow

- A recovery flow resumes **only** when the owner explicitly approves
  that named step ("yes, do the recovery on <ACCOUNT>") — and the
  owner performs it themselves, on a device and browser they already
  trust. The assistant never enters recovery codes, recovery
  addresses, or identity answers on the owner's behalf, approved or
  not; its role in a resumed recovery is to wait, then verify the
  resulting session.
- A general instruction to "continue" or "get it done" is **not**
  approval for recovery. Treat it as approval to continue everything
  *except* the recovery flow, and surface the distinction if it is
  the only thing left.

## Worked example

A task needs a file from a cloud drive. The browser route asks for a
sign-in, then presents a "verify it's you" flow asking for a recovery
address. Classification: escalation. The sign-in stops; the browser
task closes. A drive connector turns out to be connected for the same
account, and the file is fetched through it with no sign-in at all.
Report: "Sign-in escalation — stopped at the identity check; no
recovery attempted. The file was retrieved via the connected drive
account instead." Had no connector existed, the work would have
queued for the owner's persistent device, stated as blocked on that
session — not as "file not found".

## What this prevents / failure modes

- **Prevents:** assistants locking owners out of their own accounts
  by completing recovery challenges from distrusted browsers;
  repeated retries stacking failed attempts against an account;
  blocked tasks misreported as empty results, which sends the owner
  hunting for data that was never unreachable — only unrouted.
- **Failure mode to avoid:** classifying by optimism. If a screen
  might be a recovery escalation, it is one. The cost of stopping
  wrongly is a rerouted task; the cost of proceeding wrongly can be
  the account.
