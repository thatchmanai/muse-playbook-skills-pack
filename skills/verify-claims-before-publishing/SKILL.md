# Verify Claims Before Publishing

## Check claims against a primary source

- Extract the factual claims in the answer, synthesis, alert, or post
  before stating it — names, handles, prices, dates, compliance terms,
  setup or purchase status.
- Identify the primary source that could prove each claim: a live
  check, official documentation, the provider dashboard, or the
  original email, chat, or document.
- Check each claim against that source. Never treat another AI's
  output, a consolidated summary, a memory note, or a prior turn as a
  primary source for a new factual claim.
- Verify each contributor's factual assertions independently before
  publishing a multi-source synthesis. Never carry an invented handle,
  statistic, price, or term into the synthesis.
- For status questions, check the live source plus recent chats or
  email, and let the live source win when a summary disagrees — say the
  summary was stale and give the live evidence.
- Label what could not be verified as unverified; drop it or qualify it
  explicitly. Never present an unverified claim as fact to fill a gap.

## Transcribe a hard-to-read source strip by strip

- Treat a full-page read of a faded, stained, low-contrast, or
  handwritten source as orientation only — never as a transcription,
  however fluent the resulting text sounds.
- Crop or zoom the scan into close-up bands with overlap and read it
  line by line, keeping crossings-out, insertions, and marginal notes
  attached to the line they amend.
- Mark a passage that still cannot be read reliably as illegible or
  uncertain in the transcription, and say so in the report instead of
  filling the gap.
- Never pattern-complete an unreadable passage from the "typical"
  version of the document, a similar document, or the other version
  being compared — that other version is a comparison target, not
  evidence of what this source says.
- Re-check every item that differs between the source and another
  version in its close-up strip before claiming it is missing, extra,
  or in conflict, and before building anything on the difference.
- State the strip-by-strip method and any uncertain passages beside
  the comparison or transcription, so the reader can see which words
  rest on a clear read and which do not.

The failure this prevents: a confident, fluent "transcription" of a
faded handwritten card that invented ingredients appearing in no
version of the source — caught only when the owner read the card
themselves and asked where the extra items came from.

## Recognize a named thing before denying it

- Treat an unfamiliar name — a machine, device, person, place,
  project, or setup — as a lookup trigger, not as evidence that it
  does not exist, especially in a side chat, on a voice call, or
  after context has thinned.
- Search the saved records for the exact name and its likely variants
  and read the matching record before asking the owner what the name
  means or stating that no such thing exists in their setup. (This is
  the one job memory *is* the right source for: memory identifies a
  named thing; the live source still decides its current status.)
- Verify identity from the record itself when similar names are in
  play; never pattern-match a named person or device to a more
  familiar one with a similar role.
- Treat absence from the current context, and an empty or thin search
  result, as no proof of absence: say what records were checked and
  that the name was not found there, instead of denying the setup.
- When the owner has to supply a name the records already held, lead
  with the correction and name the record that establishes it.

## Verify reachability from the side that will use it

- Treat "a service is reachable at this address" as a factual claim
  that needs a test from the network that will consume it — not from
  inside the host, VM, or container that runs it.
- Check the recorded network topology before standing up a service or
  handing out its address: whether the hosting environment has any
  presence on the target network, whether routing is one-way, and
  whether the address belongs to the service host or to separate
  bridge hardware.
- Test the exact address and port from a host on the consuming network
  before telling the owner to connect to it, and report the testing
  host and network beside the address.
- Never present a service as working, or hand the owner a login or
  connection step for it, on the strength of a check that only
  succeeded inside the hosting environment itself.
- When no host on the consuming network is available to test from,
  label the address unverified and name the test still needed, instead
  of letting the owner discover the failure.
- Stop and roll back the setup when the consuming-network test fails,
  rather than handing out workarounds built on the unverified address.

## Identify the governing document

- Identify a document by its exact title, issuer, statement or issue
  date, and the period or window it governs, **before** extracting any
  rate, deadline, or term from it.
- A shared form code, issuer, branding, or file name is no proof that
  two documents are the same document, or that figures from one belong
  in the other.
- Compare the copy you are reading with the copy the owner is reading
  when both exist. Stop scenario work when the page count or content
  differs, and say plainly that your copy may be incomplete.
- Name the governing document and the figures taken from it before
  building any scenario, comparison, or calculation on those figures.
- Keep figures from an earlier or superseded document out of a scenario
  for a later period unless the governing document itself carries them
  forward.

## Quarantine superseded and withdrawn claims

- Mark a claim as withdrawn in the working record when the owner states
  the source never supported it, or you concede it came from a misread
  — and name the document and figure it must no longer attach to.
- Never re-present a withdrawn claim as a located fact in a later turn,
  summary, or scenario unless the actual page text or page image shows
  it — and then cite that page.
- Sweep a draft, summary, or follow-up for withdrawn names, rates, and
  terms before sending: a corrected record can still carry the old
  claim in another line. When the withdrawn claim already reached
  other artifacts, run the full propagation sweep below.
- When sources disagree, hold the claim, cite the source of truth, and
  say what remains unverified instead of picking the version that
  completes the answer.
- Own a correction in one flat sentence: state the verified fact with
  its source, and fix the underlying record rather than re-arguing the
  stale version.

## Propagate a correction to every artifact that inherited it

- Treat a correction as unfinished until every artifact built from
  the wrong claim has been found and fixed — drafts, published posts,
  briefs sent to other agents or people, summaries, captions, images,
  and cross-posts. Editing a live public artifact follows the same
  approval rule as publishing it did: a correction is not a bypass
  around the owner's go for that artifact.
- When a correction lands, search the records, recent chats, and
  working files for the stale claim and its likely variants, and list
  each artifact that repeats it before reporting the correction
  closed.
- Check images and captions as text carriers: a checklist, label, or
  graphic built from the stale claim repeats it even after the body
  text is fixed.
- Sweep the corrected live artifact in full for the exact stale
  phrasings and their variants, and confirm each one is absent outside
  a dated correction note that retracts it.
- Read the blocks around every correction edit in full — an edit that
  removes or replaces one item can clip the start of the next item or
  drop it from a numbered list.
- Verify the fix on a fresh fetch of the live artifact rather than
  the editor view, and name each downstream artifact corrected or
  still outstanding in the report.
- Hold any new artifact that draws on the same source material until
  the sweep is done, so the stale claim cannot be republished while
  its correction is still propagating.

## Counted gates for rendered or pasted content

Visual review is not verification for content that passes through a
rich-text editor or a paste. Text extraction collapses empty blocks,
and "spacing looked normal" is how real corruption ships. For any
high-stakes paste or publish:

1. **Before loading:** count the source's blocks (paragraphs +
   headings + list items). That is the expected count.
2. **In the editor, before publishing:** count the content's blocks and
   the **empty** blocks (blank paragraphs between real ones). Publishing
   is blocked unless empty blocks = 0 and the block count matches the
   source.
3. **After publishing:** repeat the count on the live page, compare each
   gap against the median gap, and flag outliers by number.
4. **Read the live text in full once** for paste artifacts — a paste
   can split a word across two paragraphs, and targeted spot-checks of
   expected strings will not catch it.
5. **Report the three numbers** (expected blocks / live blocks / empty
   blocks). A prose claim that formatting "looks normal" is not a
   passing result.

The failure this prevents: an article published with a key word split
across two paragraphs and uneven paragraph gaps that passed two
separate eyeball verifications before the owner caught both, reading it
themselves.

## Present the verified result

- Carry the primary source beside every published factual claim, or
  mark the claim unverified and qualified.
- State what was checked live in a status answer, not only what a
  summary said.
- Name the wrong claim, the verified fact, and the source when
  reporting a correction.

## Distill the lesson after a review or correction

- A review, audit, or correction is not finished when the defect is
  fixed. It is finished when the generalizable pattern behind it is
  written somewhere the next session will actually read.
- Bank each pattern in at least one durable form, strongest first: a
  regression test in the code, a step in a checklist or playbook, a
  standing rule in the operating notes, or a pattern note in memory.
- One-off defects need no distillation. Patterns do: a missing value
  that stringifies into a truthy one, a blank field read as "no"
  instead of "unknown," a check that reports success when it loaded
  nothing. If the same shape could recur elsewhere, it is a pattern.
- Distill in the same turn that closes the review. A lesson left only
  in a review transcript or a chat scroll is treated as not learned —
  it will be paid for again.
- When a diagnosis itself was wrong — a tool reported missing that was
  only off the search path — bank the correction the same way, so the
  next check starts from the verified fact.
