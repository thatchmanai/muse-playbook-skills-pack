# Explicit Account Send Gate — Name the Sending Account, Show the From, Verify It After

## When this applies

- The assistant sends, replies to, or forwards email in a setup with
  more than one mailbox linked (personal, work, a family member's, a
  shared or role account).
- A send is being drafted, presented for approval, or reported as sent.
- Any mail command in a chain — draft, send, reply, forward, or
  sending an existing draft — is about to run without an account
  named on it.

## Why

Mail connectors have a default account, and a command that names no
account sends from whichever mailbox the default happens to be. In
the reference setup, sends prepared in one identity went out from
another because the account was assumed rather than passed — the
draft was right, the recipients were right, and the sender was wrong,
which is the one field nobody re-reads in a sent copy. A wrong-account
send is not a cosmetic error: replies land in the wrong mailbox, the
recipient sees an identity the owner did not intend, and "unsend" does
not exist. This playbook makes the account an explicit argument at
every step, a visible field at approval, and a verified fact after
the send — never a default.

## Step 1 — Name the sending account first

1. **Determine the intended account before drafting**, from the first
   of these that settles it:
   - the account the owner names for this send — an explicit
     instruction for a specific send outranks every default below;
   - the account the task or thread belongs to;
   - the standing account rule for that kind of mail.
2. **A reply or forward goes from the account the source message
   arrived in**, and that account holds for the whole thread.
3. **Treat a connector default as an unknown identity** whenever more
   than one account is linked. "The command ran" is not evidence of
   which mailbox it ran from.
4. **Ask before sending, never settle after.** When the intended
   account cannot be derived from the thread, the task, or a standing
   rule, ask the owner which account to send from — before the send.
5. **List the linked accounts once** at the start of a task spanning
   several mailboxes, so the intended sender is chosen once and
   reused instead of rediscovered at the send step.

## Step 2 — Pass the account, and show the From

1. **Pass the account explicitly on every mail command in the
   chain** — draft, send, reply, forward, and send of an existing
   draft — using the flag or account field the connector's
   documentation names.
2. **Keep the same explicit account on the follow-up checks** for
   that send: message and thread IDs belong to the account that
   produced them, so a lookup in the wrong account finds nothing and
   proves nothing.
3. **Stop when a command would go out with no account named.**
   Resolve the account first rather than letting the default choose
   the sender.
4. **Show the From at approval.** Whenever a send is presented for
   the owner's approval, show the From account by name alongside the
   recipients, subject, and body, so a wrong sender is visible before
   anything goes out.
5. **A change of account is a change to the approved message.**
   If the sending account changes after approval, present the send
   again. Approval of a text is not approval of that text from a
   different identity.
6. **Hold ready wording with the task record** when the text is
   settled but the account question is not; park it as a draft only
   once the account is settled, in that account. A draft placed
   before the account is known has to guess a mailbox — and a guessed
   draft can sit in, or later be sent from, the wrong identity.

## Step 3 — Verify the From after sending

1. **Verify where the connector permits a Sent lookup.** For a mail
   service whose connector supports reading the Sent folder, open the
   sent copy in the named account and read its From value rather
   than assuming the command used the intended account. If the copy
   is **not** in the named account's Sent folder, do not conclude
   anything yet: check the other linked accounts' Sent folders. A
   copy found in a different account is itself the wrong-account
   evidence — and until the copy is located somewhere, never resend:
   an unlocated send is an uncertain send, not a failed one.
2. **Respect connector limits.** For any other connector, verify the
   From only in the way and under the conditions its documentation
   permits. Where no Sent lookup is permitted for that send, report
   the account as **unverified** — do not upgrade it to verified by
   confidence.
3. **Report the From by name** in the send report, next to the
   recipient and subject, with its verification status:
   `From: <ACCOUNT> (verified in Sent)` or
   `From: <ACCOUNT> (unverified — no Sent lookup available)`.
4. **Report a mismatch immediately as a wrong-account send** when the
   verified From differs from the intended account. Do not resend
   from the correct account until the owner decides whether the
   wrong-account copy stands or a second copy goes out — an automatic
   resend doubles the message instead of correcting it.
5. **Watch for replies where the mail actually went from.** If the
   owner lets a wrong-account send stand, run the reply watch in that
   account, and say which account the watch is running in.

## Worked example

The owner approves a reply drafted from a thread in `<ACCOUNT-B>`.
The send command is issued with `<ACCOUNT-B>` named explicitly; the
approval card showed `From: <ACCOUNT-B>` beside the recipients and
subject. After sending, the sent copy is read back from
`<ACCOUNT-B>`'s Sent folder and its From matches. Report: "Sent from
`<ACCOUNT-B>` (verified in Sent) to <recipient>, subject <subject>."
Had the read-back shown `<ACCOUNT-A>`, the report would lead with
"wrong-account send" and wait for the owner's call on the second copy.

## What this prevents / failure modes

- **Prevents:** mail sent from a default mailbox the owner never
  chose; approvals that reviewed everything except the sender;
  follow-up lookups that "find nothing" because they searched the
  account the mail should have come from instead of the one it did;
  silent double-sends after a wrong-account send.
- **Failure mode to avoid:** naming the account on the send but not
  on the verification lookup (or vice versa). The gate is the whole
  chain — derive, pass, show, verify — and it fails at whichever link
  falls back to a default.
- **Related playbook:** when reaching the right account requires a
  fresh browser sign-in that escalates into account recovery, stop
  and reroute instead — see `google-signin-recovery-stop`.
