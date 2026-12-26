# Client Deliverable Preflight — nothing is "ready" until it passes the checks

## When this applies

- Before presenting any deliverable, draft, decision card, approval
  option, or filled form as ready for the owner's decision or for
  sending.
- Any outward text a third party will read — documents, articles,
  posts, short email intros, cover notes, forwarded messages — at any
  length. There is no short-text exception.
- Visual deliverables (PDFs, posters, printables) and code-bearing
  deliverables (scripts, gists, repo packages) as well as prose.

## Why

In the reference setup, the failures this prevents were all
presentation failures, not work failures: a document shipped with an
extra page the owner never requested; an account-wide approval card
surfaced in an unrelated chat and the owner had to ask what they had
just approved; a rendered page carried a visual defect that a
thumbnail glance had passed. Each check below exists because the
corresponding failure reached the owner once. The common shape: the
work was done, but what was *presented* — its scope, its labels, its
rendered form — was never mechanically compared against the request.

## 1. Anchor the deliverable to its source request

- Open with the request that prompted the work, quoted or closely
  reproduced, before any synthesis or recommendation.
- Check every attribution against the source itself and state who
  wrote, said, or requested each item — rather than who the item is
  about.
- Flag any place where a person reporting an event has been rewritten
  as the person who caused or authored it, and fix the attribution
  before presenting the draft.

## 2. Match the deliverable to the requested scope

- Inventory every page, section, appendix, and attachment before
  presenting the deliverable, and trace each one to something the
  owner actually requested.
- Remove an unrequested page or section instead of keeping it because
  it looks complete or might be useful; offer it separately only when
  it has clear value.
- State the page and section count at presentation when the owner
  asked for a specific length or shape, so an added page is visible
  before they open the file.
- Treat an owner correction that a page or section was never
  requested as a scope failure, and recheck the rest of the
  deliverable for other unrequested additions before re-presenting.

## 3. Run the outward scan on the assembled text

- Run your outward-text scanner (see the pack's `outward-text-scan`
  playbook) on the complete assembled text — intro plus body plus
  footer together — before presenting or sending, and report the FAIL
  and WARN counts with the draft.
- Block presenting the text as ready while the FAIL count is above
  zero.
- Use the assistant's current public name in audience-facing text,
  never a retired nickname or internal codename.

## 4. Sweep for naming and branding the owner has ruled out

- Read the owner's recorded standing rules for professional documents
  before the sweep: which names are allowed in client-facing work,
  which brand belongs to this line of work, and which brands belong
  to other lines of work.
- Search the full text mechanically for every ruled-out name, brand,
  and series label, and report the count found for each term instead
  of claiming a clean result from a visual scan.
- Check the title against the agreed format for this kind of
  deliverable, and remove series numbering or issue labels when the
  agreed format is a subject title only.
- Search for credential figures the owner has ruled out of
  professional documents (experience-year counts and similar), and
  remove them rather than softening them.
- Repeat the full sweep after any restyle, retitle, or rebrand pass,
  because a formatting change can reintroduce a ruled-out term in a
  cover, footer, or header.

## 5. Inspect the rendered deliverable at zoom

- Render every page or image of a visual deliverable and inspect the
  rendered output itself rather than the source file or a thumbnail
  overview.
- Zoom into every place where two elements meet: borders crossing
  headings, decorations overlapping frames, warning boxes touching
  body text, images sitting beside captions.
- Check each junction for one element covering, crossing, or crowding
  another, and fix any overlap before calling the deliverable
  verified.
- Repeat the zoom inspection after every visual fix, because moving
  one element can create a new overlap at a different junction.
- Report the inspection by naming the pages rendered and the
  junctions checked, rather than claiming the deliverable was
  verified by eye in general terms.
- Treat an owner screenshot of a rendered defect as a failed
  verification: reopen the whole junction sweep on every page, and do
  not narrow the recheck to only the spot the owner flagged.

## 6. Review code-bearing deliverables for overbuilding

- Run an overbuilding review pass before presenting a deliverable
  that contains code or scripts, alongside your normal reviewer stack
  rather than instead of it.
- Read the code the change touches, not only the diff — including
  callers, tests, fixtures, config, and exports the change reaches.
- Check, in this order: what can be cut; bugs the change introduces
  outside the diff; security and trust-boundary validation; risky
  logic with no test; slow paths under the load the deliverable will
  actually see.
- State each finding as what the code does, what goes wrong, how to
  fix it, and what happens if it is skipped, ranked most important
  first.
- Close the review by stating what was deliberately left out or not
  built and any risk the owner must know. Treat a review that reports
  no cuts considered as not run.

## 7. Pass the glance test before presenting for a decision

- Apply this check to anything presented for the owner to approve,
  choose, copy, or act on at a glance — decision cards, approval
  options, filled drafts, links — not only to finished documents.
- Label every option or button with the outcome it produces in words,
  so a keep or cancel choice never hides behind a bare Approve or
  Reject that the owner has to ask about.
- Name the exact subject of every approval before the card or option
  reaches the owner: the file or item, the destination site or
  recipient, the route it travels, and whether approving grants it
  once or durably.
- Warn the owner in the chat they are actively reading before
  triggering an approval card from another chat or a background task,
  because account-wide cards surface wherever the owner is and read
  as part of whatever they are doing there.
- Disambiguate a name that collides with something else in play by
  saying what the approval is *not* — a file about a device versus
  the physical device, a topic word versus an upload route, work in
  another chat versus the task in front of them.
- Give a defer or park option separate fields for why it is parked
  and for any alternate instruction or condition that applies while
  parked, because "not now" alone cannot carry a condition such as
  waiting until the owner is home.
- Present copyable text as readable prose first and the copy control
  second, never as a copy window alone that the owner cannot read in
  full.
- Open or otherwise verify every link before sending it and confirm
  it lands on the intended page, rather than sending a URL built from
  a remembered path pattern. One exception: never *open* a link whose
  opening is itself an action — a one-time sign-in or verification
  link, an unsubscribe or confirm link, a password-reset link. Verify
  those by construction and by their record instead, and say that is
  what you did.
- Check each filled draft against the agreed contact and field block
  before showing it, and state the reason at presentation when a field
  is deliberately included in some drafts and omitted from others, so
  the difference never has to be asked about.
- Treat an owner question about what an option means, what they just
  approved, where a field went, or whether a link works as a failed
  glance test even when the presentation was technically accurate.
  Fix the presentation itself, and recheck the other items presented
  with it for the same gap.

## 8. Verify before calling it ready

- Present the preflight result with the draft, naming each check run,
  the terms searched, and the counts found.
- State the deliverable as a draft awaiting the owner's approval
  unless the owner has already approved that exact version for
  sending.
- Stop and fix any failed check before presenting the deliverable as
  ready, rather than presenting it and letting the owner catch the
  failure.

## Working notes

- Run the preflight once on the complete assembled document instead
  of section by section, because covers, footers, and opening pages
  are where attribution and branding failures concentrate.
- Keep a short list of the ruled-out terms for the current line of
  work beside the draft while assembling it, so the sweep terms are
  ready when the draft is complete.

*Prevents:* unrequested pages shipping as "complete," approvals the
owner cannot identify at a glance, ruled-out names and brands leaking
into client text, and rendered defects passing a thumbnail review.
