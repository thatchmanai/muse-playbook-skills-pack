# LinkedIn Account Identity — the displayed name is not the name they go by

## When this applies

- Any LinkedIn work: profile, article editor, jobs, messages.
- Any delegated brief, panel instruction, or scheduled job prompt
  that touches LinkedIn.
- Any moment a LinkedIn session's sign-in state is about to be
  reported as a problem.

## Why

Some owners have exactly one LinkedIn account, and it displays their
**legal** name — while everyone, including the assistant's own notes,
knows them by a different preferred name. In the reference setup,
delegated agents repeatedly hit a session signed in under the legal
name, concluded it was the wrong account, and stopped or went looking
for a second account under the preferred name — an account that does
not exist. Each fresh delegation re-derived the same wrong stop. The
fix is not memory; it is carrying the identity fact, verbatim, into
every piece of delegated work, and checking the displayed name against
the *confirmed* identity rather than against the preferred name.

Set your placeholders once, locally:

- `<LEGAL-NAME>` — the name the account actually displays.
- `<PREFERRED-NAME>` — the name the owner goes by everywhere else.

## Recognize the account

- Treat a LinkedIn session that displays `<LEGAL-NAME>` as the
  owner's account, because the owner has exactly one LinkedIn account
  and `<LEGAL-NAME>` is their legal name, while `<PREFERRED-NAME>` is
  the name they go by. This playbook applies only where the owner has
  confirmed that one-account fact; confirm it once against a second
  identifier (the account's profile URL, recorded locally with the
  placeholders) rather than from the displayed name alone.
- Automated-access rules are the adopter's responsibility: check
  LinkedIn's User Agreement on automated access before adopting a
  workflow that drives a session, and comply with it. LinkedIn's
  User Agreement restricts bots and other automated methods; where
  it prohibits the automated form of a step, run that step in a
  human-operated session instead — the identity checks in this
  playbook apply the same way.
- Accept a "Sign in as `<LEGAL-NAME>`" prompt as the sign-in to their
  account and proceed with the work.
- Never ask the owner for a `<PREFERRED-NAME>` LinkedIn login and
  never restart work to look for one, because no second LinkedIn
  account exists.
- Stop for identity only when the session shows a profile belonging
  to a different person. Report a session with no sign-in at all as
  blocked on sign-in rather than as a wrong account.

## Carry the identity into delegated work

- Put this line verbatim into every browser task, delegated agent
  brief, panel instruction, and scheduled job prompt that touches
  LinkedIn: "The owner has one LinkedIn account and it displays as
  `<LEGAL-NAME>` because that is their legal first name, so a session
  signed in as `<LEGAL-NAME>` is their account."
- Never write brief language that frames the `<LEGAL-NAME>` session
  as a shortcut to avoid, or that directs sign-in under another name
  or another email for LinkedIn.
- Read a delegated brief once before dispatch for any identity
  instruction that contradicts this rule, and remove the
  contradiction before the work starts.

## Verify before reporting a sign-in problem

- Read the name shown on the profile or account menu before declaring
  an account problem, because the displayed name is the evidence the
  stop would rest on.
- Compare the displayed name against the confirmed identity in this
  playbook, not against the preferred name `<PREFERRED-NAME>`.
- Report the state as "signed in as `<LEGAL-NAME>`, the owner's
  account," when that is what the session shows, and state the
  outcome of the work itself as done, blocked, or parked with that
  evidence.

## Working notes

- Route LinkedIn work to a browser or device that already holds the
  signed-in session when one surface is signed out, instead of
  searching for a different account.
- Batch LinkedIn tasks that need the signed-in session into one run
  once the account is recognized, because each fresh delegated start
  is another chance to re-derive the wrong account stop.

*Prevents:* delegated work stalling on a phantom second account,
sign-in problems reported for a healthy session, and the owner being
asked for credentials that do not exist.
