# Substack Publish Preflight — paste from a staged file, count the blocks, read it back

## When this applies

- Loading, drafting, scheduling, or publishing a post in the
  Substack editor.
- Any correction or re-load of an existing Substack draft.

Automated-access rules are the adopter's responsibility: check
Substack's terms on automated access before adopting a workflow
that drives a signed-in editor, and comply with them.

## Why

In the reference setup, Substack loads failed in ways a spot check
could not see: text typed into the editor with synthetic keystrokes
dropped letters and merged paragraphs; extracted text hid blank
paragraphs entirely, so a draft full of double carriage returns
"matched" its source on total count while its spacing was wrong; and
a bare link pasted as plain text was silently converted by the editor
into a full embed of the linked content — hundreds of lines rendered
inline where one link line belonged. Each step below is the
mechanical counter to one of those failures: stage the exact text as
a file, paste rather than type, count blocks *and* empty blocks in
the editor itself, and read the whole thing back before publishing.

## 1. Stage the text as a file

- Save the exact approved post text as a staged file before opening
  the editor, with headings, image placements, and links in their
  final order.
- Count the staged blocks before loading, where a block is a
  paragraph, a heading, or a list item, and record that number as the
  expected count.
- Confirm the staged file is the version the owner approved, and name
  any draft-only, schedule, or publish instruction exactly as the
  owner gave it before starting.

## 2. Use the signed-in route

- Check the current standing route for Substack before choosing a
  browser: use the browser the standing route names for this
  service, because a browser the service has not accepted for
  sign-in can accept a password and still fail sign-in. If sign-in
  fails, the owner signs in manually in their normal browser.
- Work in the signed-in session the standing route names. The owner
  receives and opens any emailed verification link themselves,
  inside that same session; the assistant never reads, opens,
  relays, or logs the link.
- Check the machine queue and live activity before claiming a machine
  session for the load, and queue the work instead of starting when
  the machine is already claimed.

## 3. Enter text by clipboard paste

- Paste the body into the editor from the staged file through the
  clipboard instead of typing it with synthetic keystrokes, because
  direct typing in this editor has dropped letters and merged
  paragraphs.
- Paste one complete post at a time, and keep the staged file open as
  the comparison source until the live post is verified.
- Discard and re-paste a draft whose entered text already shows
  dropped letters or merged paragraphs, rather than repairing
  scattered errors by hand in the editor.
- Never paste a link to a multi-file snippet/gist page as bare text:
  in the reference setup, Substack converted it into a full embed —
  every file in the linked page rendered inline, hundreds of lines.
  Insert such links
  through the editor's Link dialog with the URL as its own link text,
  then check the block's style is Normal text (the leftover block can
  inherit code-block styling). Any load containing such a link must
  verify during read-back that the link renders as one line, not an
  embed.

## 4. Read back before publishing

- Read the full entered text in the editor before publishing and
  compare it against the staged file block by block, because a
  targeted check for a title or a link does not catch dropped letters
  or merged paragraphs.
- Count the entered blocks and block publishing when the count
  differs from the expected count until the difference is explained
  by an editor heading or image block.
- Count the **empty** blocks in the editor — blank paragraphs /
  double carriage returns between real paragraphs and headings (the
  no-double-carriage-return rule) — and require empty blocks = 0
  before reporting the load as done. Take this count in the editor
  itself, never from extracted text, which collapses empty paragraphs
  and hides them; a matching total block count is not proof of clean
  spacing. Report expected blocks, entered blocks, and empty blocks
  in every load report.
- Check that images, dividers, and links appear once each and in the
  staged order, and that no placeholder text remains in the draft.

## 5. Verify the live post

- Read the published post in full once after publishing and compare
  its opening, middle, and closing blocks against the staged file.
- Report the entry method, the expected block count, the live block
  count, and the full read result in every load or publish report,
  and never report a pass from a spot check alone.
- State the outcome as published, draft only, blocked, or parked, and
  name what remains unresolved when the state is not published.

## Working notes

- Load a long post in one paste from the staged file instead of
  several typed sections, because one source makes the block-by-block
  comparison exact.
- Publish a corrected draft from a fresh paste of the staged file
  when corruption is widespread, because rebuilding from the source
  is faster and safer than hunting single dropped letters.

*Prevents:* silently corrupted post text, hidden blank-paragraph
spacing shipping live, one-line links exploding into full-page
embeds, and "verified" reports based on spot checks.
