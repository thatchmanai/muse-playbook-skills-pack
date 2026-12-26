# LinkedIn Article Publish Preflight — count it, edit it once, verify it live

## When this applies

- Loading, editing, or publishing a LinkedIn article.
- Editing a live LinkedIn profile field (About, headline, and
  similar).
- Any LinkedIn session work where the account identity is in question
  (see the pack's `linkedin-account-identity` playbook; the identity
  rules are repeated here because article runs kept failing on them
  first).

Automated-access rules are the adopter's responsibility: check
LinkedIn's User Agreement on automated access before adopting a
workflow that drives a session, and comply with it. LinkedIn's User
Agreement restricts bots and other automated methods; where it
prohibits the automated form of a step, run that step in a
human-operated session instead — the preflight checks apply the
same way.

## Why

In the reference setup, LinkedIn publishing failed in four distinct
ways, each more than once: work stopped at the sign-in screen because
the session displayed the owner's legal name instead of the name they
go by; a published article carried a word split across two paragraphs
and uneven spacing that two eyeball checks had passed; an update from
a stale editor tab republished an old snapshot and reverted graphics
edited elsewhere; and a profile-field replacement, drafted from a
partial capture, silently dropped a block that was live. Every step
below is the mechanical counter to one of those failures.

## 1. Recognize the account

- Treat a LinkedIn session that displays `<LEGAL-NAME>` as the
  owner's account: the owner has exactly one LinkedIn account,
  `<LEGAL-NAME>` is their legal name, and `<PREFERRED-NAME>` is the
  name they go by. That recognition rests on the companion playbook's
  confirmation: the one-account fact confirmed by the owner and
  checked once against a second identifier (the account's profile
  URL, recorded locally) — a matching displayed name alone is not
  enough.
- Accept a "Sign in as `<LEGAL-NAME>`" prompt as the sign-in to their
  account and proceed. Never ask for a `<PREFERRED-NAME>` LinkedIn
  login and never restart work to look for one; no second account
  exists.
- Stop for identity only when the session shows a profile belonging
  to a different person; report a session with no sign-in at all as
  blocked on sign-in rather than as a wrong account.
- Put the identity line verbatim into every browser task, delegated
  brief, panel instruction, and scheduled job prompt that touches
  LinkedIn (wording in `linkedin-account-identity`). Never write
  brief language that frames the `<LEGAL-NAME>` session as a shortcut
  to avoid or directs sign-in under another name or email, and read
  each brief once before dispatch to remove any contradicting
  identity instruction.
- Before declaring an account problem, read the name shown on the
  profile or account menu and compare it against the confirmed
  identity here, not against `<PREFERRED-NAME>`.

## 2. Count the source before loading

- Count the source draft's blocks before opening the editor, where a
  block is a paragraph, a heading, or a list item, and record that
  number as the expected count.
- Search the full source text mechanically for every term the owner
  has ruled out of outward text, and report the count found for each
  term instead of claiming a clean result from a visual scan.
- Check that headings use the house heading case (reference setup:
  APA Title Case), that any copyable prompt block is marked to be set
  in italics in the editor, and that the footer matches the current
  standard footer for that article.
- Confirm the cover image, in-body graphics, and footer in the source
  package are the approved versions, and name any item still awaiting
  the owner's decision before loading.
- Confirm the publication target in the editor before publishing,
  because standalone article versus newsletter edition is a per-item
  decision the owner makes — in the reference setup, the editor
  defaulted to attaching a new article to the owner's newsletter
  unless standalone publication was explicitly chosen. Block
  publishing on a mismatch.

## 3. Edit in one session only

- Close every other editor tab or copy of the article before making
  changes, because an Update from a stale editor session republishes
  the whole article from its open-time snapshot and can revert
  graphics and edits made elsewhere.
- Open one fresh editor session, apply all pending changes together
  in that session, and press Update once.
- Stop and recheck from a fresh session when an Update result looks
  duplicated, reverted, or different from what the session showed,
  rather than pressing Update again from another open copy.
- Refuse a duplicate edit request when a read-only check of the live
  page shows the requested change is already live, and report the
  live evidence instead of editing again.

## 4. Run the counted verification

- Count the blocks in the editor before publishing, and count the
  **empty** blocks between real ones, because text extraction and a
  visual scroll collapse empty paragraphs and cannot prove spacing.
- Block publishing unless empty blocks = 0 and the editor block count
  matches the expected source count, and state both numbers when
  reporting the result.
- Read the full loaded text once for paste artifacts such as a word
  split across a paragraph break, because targeted string checks for
  dates, terms, and footers do not catch them.
- Compare the end of the loaded text against the end of the source
  draft, item by item for any closing list, so a missing tail is
  caught before publishing rather than found on the live page.
- Repeat the block count on the published page, compare each gap
  between paragraphs against the median gap, and flag outliers by
  number.
- Report the three numbers in every load or publish report —
  expected blocks, live blocks, empty blocks — and never report
  spacing as passing from a prose claim that it looks normal.
- Read the live article in full once after publishing; confirm the
  cover, graphics, and footer are the approved versions and appear
  exactly once; and state the outcome as published, draft only,
  blocked, or parked, with the counts and checks that support that
  state.

## 5. Replace a profile field only from a full live capture

- Capture the complete live text of a profile field such as About or
  the headline before drafting any replacement for it, and record its
  character count, because a prep excerpt, a summary, or a remembered
  version can omit a whole block that is live today.
- Build the replacement from that full capture, never from a partial
  view of the field, and diff the proposed text against the captured
  live text before saving.
- List every live block, section, or sentence the proposed text
  omits, shortens, or rephrases, and treat any omission the owner has
  not approved as a block on saving rather than as part of the edit.
- Show that omission list with the draft when the edit deletes,
  narrows, or rephrases text the owner dictated or approved earlier,
  and take the owner's decision on that specific diff before saving.
- Read the saved field back in full after saving, verify its
  character count, and confirm each retained live block is present
  exactly once. Report the live before-count, the omitted-blocks
  list, and the live after-count in the edit report.
- Restore any unapproved omission in the same session when the
  read-back finds one, verify the restoration by a second full
  read-back, and report the field as blocked or parked rather than
  done until that verification passes.

## Working notes

- Route LinkedIn work to a browser or device that already holds the
  signed-in session when one surface is signed out, instead of
  searching for a different account.
- Batch LinkedIn tasks that need the signed-in session into one run
  once the account is recognized, because each fresh delegated start
  is another chance to re-derive the wrong account stop.
- Run the preflight once on the complete article instead of section
  by section, because covers, footers, graphics, and closing lists
  are where load and publish failures concentrate.
- Batch every pending change to a published article into one session
  even when the changes arrive from different chats, because changes
  that have to coexist on one article are safest applied together.

*Prevents:* phantom-account stops, paste corruption and phantom
spacing passing eyeball review, stale-tab updates reverting live
edits, silent newsletter attachment, and profile edits that quietly
delete live text.
