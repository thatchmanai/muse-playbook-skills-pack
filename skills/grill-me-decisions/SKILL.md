# Grill Me — Decisions — Interview the Owner Before a Consequential Commitment

*Credits: adapted from the `grilling` / `grill-me` / `grill-with-docs`
skills in mattpocock/skills (MIT license), generalized from software
design to any consequential decision. Full upstream notice:
`THIRD-PARTY-NOTICES.md` at the pack root.*

## When this applies

- The owner says "grill me," "stress-test this," "poke holes in this,"
  or asks to be interviewed before committing to a plan or decision.
- A consequential decision is about to be made on a vague brief, and
  misalignment now would cost rework later — a role to take, a goal to
  set, a purchase, a project plan, an argument about to be published.

## When this does NOT apply

- A settled decision, a quick factual question, or work the owner has
  already directed. Grilling a decided matter is friction, not help.

## Why

The failure this prevents: building the whole thing on a brief that
was never actually agreed. The assistant guesses at the half-dozen
sub-decisions the brief left open — scope, success measure, what a key
term means — discovers the guesses were wrong only after the work
exists, and the rework costs more than the interview would have. The
opposite failure is just as real: an unstructured "any questions?"
dump that asks everything at once, including questions whose answers
depend on each other, so the owner answers a downstream question with
a guess and that guess hardens into a premise. This playbook replaces
both with a decision tree worked in dependency order, in rounds small
enough to answer in one sitting, where every question carries the
assistant's recommendation so the owner is reacting, not composing.

## The design tree and the frontier

- Map the decision as a tree: every decision branches into the
  decisions that hang off it.
- Work the tree in rounds. The **frontier** is every decision whose
  prerequisites are already settled — the questions that can be asked
  now without guessing at answers not yet heard.
- A question whose answer depends on another question still open in
  this round belongs to a later round, not this one.
- Cap a round at 3–4 questions. Asking the whole frontier at once
  produces a pile-up the owner has to untangle; the cap keeps a round
  answerable in one sitting.

## Running a round

Format each question like this:

```
❓ **Q1** - **<question title>**: <question body — include the real
choices where there are choices>

➡️ <your recommended answer, and one line on why>
```

- Word each question so "yes" accepts the recommended answer.
- Always give a recommended answer. A grilling question with no
  recommendation is a quiz, not help.
- Then wait. Do not proceed to the next round, and do not start the
  underlying work, until the owner answers.

## Facts are the assistant's job; decisions are the owner's

- Never ask the owner for a fact that can be looked up — memory, their
  files, their accounts, or the web. Look it up (or dispatch a lookup)
  and bring the fact into the round as given.
- A running lookup is an unsettled prerequisite: only the questions
  downstream of it wait; ask the rest of the frontier now.
- Do not re-ask a question the owner has already settled, in this
  session or in an earlier one. Settled is settled. If new evidence
  reopens one, say what changed and ask only that one again.

## Sharpen the language as you go

- When a term is doing heavy work and means different things to
  different readers (a role title, a scope word, a success measure),
  pin it in the round and add it to the decision record's glossary.
- A pinned term pays off every later session: fewer words, fewer
  tokens, fewer misunderstandings.

## Closing the session

- The session is done when the frontier is empty: every branch
  visited, nothing left silently assumed.
- Close with a decision record, in this shape:
  - **Decision** — what was decided, in one or two sentences.
  - **Settled branches** — the sub-decisions and their answers, one
    line each.
  - **Glossary** — any terms pinned during the session.
  - **Deliberately not decided** — branches consciously left open,
    and what would reopen them.
  - **Next action** — the first concrete step, and whose it is.
- Do not act on the decision until the owner confirms the record
  matches the shared understanding.
- Save the record where the work lives (the goal's workspace, the
  project folder, or the draft's package) — a decision record left
  only in chat is treated as not recorded. Note durable decisions in
  memory the same turn.

## Guardrails

- Relentless about the decision, never about the person. No question
  is a gotcha; every question exists because its answer changes what
  happens next. If it doesn't, cut it.
- If the owner says stop, or answers a round with a direction instead
  of answers, take the direction — the grilling serves the decision,
  not the other way round.
- Keep rounds in the owner's vocabulary. Plain words, no methodology
  jargon beyond Q / recommendation / frontier.

## What this prevents / failure modes

- Work built on guessed sub-decisions, discovered wrong at delivery.
- A downstream question answered with a guess that hardens into a
  premise for everything built on it.
- The owner re-asked questions they already settled, in this session
  or an earlier one.
- A "decided" outcome that exists only in chat scroll and is silently
  re-litigated next session.
- The assistant starting the underlying work before the record is
  confirmed — agreement in the round is not yet agreement on the
  record.
