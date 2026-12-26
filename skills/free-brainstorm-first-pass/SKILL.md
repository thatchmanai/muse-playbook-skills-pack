# Free Brainstorm First Pass — Cheap Idea Volume Before Expensive Judgment

## When this applies

- Brainstorming where volume matters more than depth: names, titles,
  angles, hooks, topic lists, headline variants.
- As a pre-pass before an expensive consultation round (a panel of
  frontier models, a senior reviewer, a paid brainstorming session), so
  the expensive seats react to a shortlist instead of generating from
  zero.
- When the owner's usage budget is the constraint and the task is pure
  generation — no judgment, verification, or decision is being asked
  for yet.

## When this does NOT apply

- Facts, research, verification, or anything a decision will rest on.
  Free-tier output is raw material, never evidence.
- Anything sensitive or personal. The external free tiers are
  third-party services: send no private data, no real people's names,
  and no unpublished strategy detail — if a topic needs any of those
  to make sense, it is not a free-lane task at all. (A lane running a
  model on the owner's own machine is not a third party; the ban
  still applies to it, because its output feeds the same synthesis.)

## Why

The failure this prevents: spending the expensive resource on the
cheap part of the work. A full consultation round burns frontier-model
tokens (or senior attention) generating a long list of mostly obvious
ideas, when the actual value of the expensive seats is judging, cutting,
and improving a shortlist. The second failure: treating a free lane's
silence as an empty result. In the reference setup, the anonymous
no-key lane turned out to be unreliable from a cloud VM — its daily
quota is per-IP, and a shared egress address had already exhausted it
before the run started — and a local-model lane was unreachable from
the VM because the VM has no presence on the home LAN. Both failures
were recorded as what they were (quota exhausted, lane unreachable),
not as "the models had no ideas," and the owner chose whether to spend
the expensive round instead. A lane that wasn't reached is "not run,"
never "empty."

## The lanes — try in order, report each honestly

1. **Anonymous free endpoint** — no key, no account (for example, a
   public text-generation endpoint offering a small open model).
   Space calls generously (reference: at least 15 seconds apart);
   these quotas are small and shared. Use only endpoints whose terms
   permit this kind of automated use. Expect small-model quality:
   useful volume, some drift and vagueness.
2. **Local model on the owner's own machine** — a locally served model
   (for example, an Ollama instance on a home machine). Only reachable
   from a machine on that network, or from a session running on the
   host itself. If your environment has no presence on that network,
   this lane is *expected* to fail — record that; do not report the
   model as down.
3. **Optional free-key lanes** — only if the owner has already set them
   up through a secure credential store (fast hosted free tiers,
   free developer keys, free-model routers). Never ask the owner to
   paste a key in chat, never write a key to a file, and do not ask
   the owner to create one mid-run. A lane with no key configured is
   not called — and is still named in the run's report as
   "not configured," like every other lane outcome.

## The procedure

1. **Settle the brief first.** Get the topic in one sentence, plus:
   number of ideas (default 10), language, and constraints (audience,
   tone, budget, things to avoid). If the topic is vague, restate it in
   your own words and get the owner's yes before calling anything.
2. **Build ONE identical prompt for every lane.** Same wording, same
   count, same constraints — otherwise the lanes' outputs can't be
   compared or merged. A proven shape: "Brainstorm on: `<topic>`. Give
   `<N>` short and different ideas, in `<language>`. Constraints:
   `<constraints>`. Format: numbered list, one idea per line, no long
   explanation."
3. **Call each available lane once, sequentially.** Keep each answer
   as-is, labeled with provider + model + time. A failed call (auth
   error, rate limit, timeout, unreachable) is recorded as failed —
   never invented, never silently dropped from the report.
4. **Synthesize — the assistant is the synthesis voice:**
   - Remove duplicates: the same idea in different words is one idea.
   - **Consensus** section: ideas more than one lane produced. Label
     this as agreement among small models — a sorting signal only,
     NOT evidence of quality.
   - **Unique** section: the best one-lane ideas, kept on their merits.
   - **Wild** section: risky or odd ideas, kept apart, not discarded.
   - Return a top 5 or top 10, each with its source lane, plus ONE
     proposed next step.
5. **Second round only on the owner's pick.** If the owner selects 2–3
   ideas, send one refinement prompt on just those ideas to the same
   lanes. Never automatic — an unrequested second round spends the
   attention the lane exists to save.
6. **Hand off honestly.** When the shortlist feeds a real consultation
   round, the handoff prompt states that the list came from the free
   first pass and that the expensive seats should judge, cut, and
   improve it — not treat inclusion as endorsement.

## Guardrails

- **Watch-only on cost.** This lane exists to SAVE the expensive
  resource. If every free lane fails, say so and let the owner choose
  a normal round — do not quietly substitute frontier sessions.
- **Ideas are not facts.** Any name, price, or claim a free model
  produces gets verified before use, under your normal claims-checking
  procedure.
- **Report only what a run actually did.** "Not run," "unreachable,"
  and "quota exhausted" are results; an invented list is not.

## Worked example

Owner: "I need name ideas for a new community newsletter."

Brief settled: 10 ideas, plain language, local-community audience,
nothing corporate-sounding. One identical prompt goes to three lanes.
Two answer — the anonymous lane and a free-key lane; the local-model
lane is unreachable from this environment (recorded as such —
expected, no LAN presence). Synthesis: 4 ideas appear in both
answering lanes (consensus), 3 one-lane ideas kept on merit (unique),
2 odd ones parked (wild), and 1 dropped as a near-duplicate in
synthesis. Returned: a top 5, each with its source lane, and one
proposed next step — "take the top 5 to the full consultation round
for judging." Nothing about the unreached lane is reported as an
empty result.

## What this prevents / failure modes

- Frontier budget spent generating obvious first-draft volume instead
  of judging a shortlist.
- A failed or unreached lane reported as an empty result, and a
  decision made on that basis.
- Cross-lane comparison corrupted by giving each lane a different
  prompt.
- Small-model agreement mistaken for evidence of quality.
- Private material leaked to free third-party tiers for a task that
  never needed it.
