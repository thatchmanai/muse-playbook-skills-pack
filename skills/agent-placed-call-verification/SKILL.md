# Agent-Placed Call Verification — A Call Is What Its Transcript Says, Not What Its Brief Asked For

## When this applies

- The assistant places a phone call on the owner's behalf, through a
  calling tool or a delegated calling agent.
- A call is scheduled to go out later, or redialed after a failure.
- The assistant is about to report a call's outcome: what was filed,
  promised, quoted, or agreed.
- A call might patch the owner in live.

## Why

Agent-placed calls fail in two characteristic ways, and both look
like success from the outside. First, the setup failure: in the
reference setup, a "scheduled call" existed only as a note describing
it — the calling tool's own arguments were never set — so the call
simply never dialed, and the miss was discovered after the time had
passed. Second, the reporting failure: an early call was reported as
a completed filing from its summary, and only the full transcript
showed the agent had registered something else entirely — a callback
request, under the wrong case type. A brief is a request, not an
outcome; a summary is a pointer, not a transcript. This playbook makes
the call placeable as written, settles the predictable encounters
before dialing, and reports only what the matched transcript
establishes.

## Part 1 — Set the call up so it can dial

1. **Lock the dial details in the tool itself.** Number, time, and
   brief go into the calling tool's own scheduled-call arguments. A
   scheduler entry, note, or chat message that merely *describes* a
   call does not place it.
2. **Check placeability before the time.** Well before the scheduled
   moment, verify the setup is complete as written. If it is not
   placeable, tell the owner *before* the time — never after — and
   offer the alternatives: set it up together in chat now, or hand
   the owner a script for their own call.
3. **State wanted and unwanted outcomes in the owner's terms.** The
   brief names the outcome that must happen and, just as plainly, the
   outcome that must not: the case type, filing, or commitment that
   must not be opened reads as explicitly as the one that must.
4. **Warn before any possible patch-in.** If a call might connect the
   owner live, warn them in their active chat first, with a short
   response script ready for that moment. No cold surprises.

## Part 2 — Settle the five common encounters before dialing

Ask the standard pre-call questions before any call, using the
owner's standing answers as defaults and asking only about
call-specific deviations. A preference that is not written into the
locked brief does not exist on the call.

1. **Voicemail.** If the standing answer is to leave a message, the
   brief carries the exact questions, any reference numbers, and the
   callback number, and says never to hang up silently. A silent
   hang-up is a failed attempt, never a message left.
2. **Needs the owner live.** The brief states the sequence: the other
   side goes on hold, the owner is briefed in chat, and only then are
   they connected — never a cold transfer. It also states the
   fallback when the owner cannot be reached (for example, take a
   callback), so the call does not die without a next step.
3. **Verification limits.** Name what the agent may give (typically a
   name, a date of birth, reference numbers) and what it must never
   give. Two classes: **never on any call, no exceptions** —
   passwords, one-time codes, and account security answers; and
   **never by default** — government ID numbers and payment or bank
   account numbers, which move only on the owner's explicit
   authorization for a named call. Anything authorized for a brief
   or spoken on a call can persist in tool arguments, recordings,
   and transcripts — prefer a live owner handoff for sensitive
   identifiers. A demand for a forbidden identifier is a handoff
   trigger, not a reason to improvise.
4. **Money and commitments.** The brief states: the agent makes no
   payments and no commitments, collects any quoted figures, and
   reports back for the owner's decision.
5. **Dead end.** The agent must ask who *can* help and leave with a
   name, an organization, and a number or reference before ending
   the call.

Then:

6. **Read the locked brief back** before a scheduled or redialed call
   dials. Verify all five answers are present in the locked arguments
   in so many words — not only in chat, a note, or a job description.
7. **Do not promise control the tool cannot enforce.** Where a step
   such as brief-before-connect is a request to the calling agent
   rather than a hard gate, say so plainly before the call, and say
   what will happen instead. A correct brief can still be disobeyed
   on a live call; never report the brief as the outcome.

## Part 3 — Report only from the matched transcript

1. **Match before reporting.** Match every transcript to its own call
   before reporting anything from it: call identifier, start time,
   destination, and attempt order, checked against the call placed.
2. **The summary is a pointer, never the outcome.** Read the full
   transcript of that call and report only what its words establish.
3. **Say "transcript pending"** for any call whose transcript has not
   arrived or cannot be matched. Do not fill the gap from another
   attempt, an earlier summary, or what the brief asked for.
4. **One line per attempt.** When several calls go to the same place,
   keep a separate line for each. Transcripts can arrive out of
   order, and an outcome from one attempt never closes or describes
   another.
5. **Report automated-menu results as exactly what they were.** A
   callback registration, a feedback label, or a case of the wrong
   type is not the requested filing; a promised callback is not a
   conversation.
6. **Cite the words behind consequential claims.** Quote or cite the
   transcript behind any reference number, filing, investigation, or
   follow-up time. Automated transcripts can mishear digits, letters,
   and names — verify critical identifiers against the audio or a
   written confirmation before acting on them. If the transcript
   does not carry it, the claim
   stays out of the report.
7. **Ask for the reference and its type.** Before ending any call
   that reaches a person, the brief asks for the reference number
   *and* the exact case type — a number without its type can hide
   the wrong case.

## Part 4 — Correct without compounding

1. **Lead with the correction** when a later matched transcript
   overturns an earlier report. Name which call the correction rests
   on and what changes for the owner.
2. **Restate the whole current state once**, attempt by attempt, so
   the owner never has to rebuild it from fragments.
3. **Audit every transcript against the brief.** Log each miss; name
   whether it was a brief gap or the agent disobeying a correct
   brief; fold the fix into the next brief verbatim.
4. **Stop redialing after the same failure twice** — a menu loop, a
   voicemail hang-up with no message — and bring a workable
   alternative instead, such as a written submission ready for the
   owner's go. Never claim in that alternative that a voicemail was
   left unless the matched transcript shows it.
5. **Prepare the written version in parallel** when the organization
   also accepts written submissions. It gives the owner a real choice
   the moment a call fails, with the identifiers already checked.

## Legal note

Call recording and transcription rules, and rules about AI-generated
voice calls, vary by jurisdiction — including whose consent a
recording needs. The operator is responsible for complying with the
rules that apply to their calls; this playbook's transcript
discipline assumes the recording itself is lawful. The brief should
also have the agent identify itself as calling on the owner's
behalf, early in the call, and disclose that it is an automated/AI
caller where the applicable rules require it.

## What this prevents / failure modes

- **Prevents:** scheduled calls that never dialed because they lived
  only in a note; outcomes reported from summaries and briefs instead
  of transcripts; wrong-type filings reported as the requested one;
  silent voicemail hang-ups reported as messages left; cold transfers
  of an unprepared owner.
- **Failure mode to avoid:** treating a well-written brief as a
  guarantee. The brief disciplines the setup; only the matched
  transcript disciplines the report.
