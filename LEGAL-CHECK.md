# Legal Checkpoint — Muse Playbook Skills Pack, expansion to 21 playbooks

- **Date/time:** Dec 25, 2026, ~8:15 PM ET (America/New_York)
- **Package:** staged expansion of `muse-playbook-skills-pack` — 15 new
  playbooks added, 1 existing playbook refreshed
  (`verify-claims-before-publishing`), README/ADAPTING rewritten,
  `THIRD-PARTY-NOTICES.md` added. Push set: 31 files (README, ADAPTING,
  LICENSE, THIRD-PARTY-NOTICES, LEGAL-CHECK, .gitignore, 25 files under
  `skills/`).
- **Reviewers completed:** Claude (CLI, fixed screen prompt, full text,
  two rounds), Codex (CLI, full text, two rounds), Antigravity (CLI —
  full-text run exceeded its argument limit, so it ran in scoped
  sections covering every file: 2 halves/quarters sets, two rounds).
  **Copilot CLI: NOT RUN — monthly quota exhausted** (verified with a
  test prompt). Per the house backup-gate rule, Antigravity served as
  the substitute adversarial layer; this substitution is a recorded
  deviation, not a pass. Gemini: not run (panel seat's auth not
  working, per protocol).
- **Raw flag count:** 80 flags across all runs (Claude 35, Codex 11,
  Antigravity 34), before dedupe and triage.
- **Verified fix-before-publish flags — all resolved:**
  - Example scan config carried the owner's real retired phrasings →
    replaced with invented examples.
  - MIT notice retention for the two adapted playbooks (antislop,
    grill-me-decisions) → `THIRD-PARTY-NOTICES.md` added with both
    upstream notices; LICENSE cross-notes it; both Credits lines point
    to it.
  - README/SKILL contradictions and overclaims (checkpoint count,
    "provably", "every failure is real", "no personal data",
    rollout-order "last") → corrected or qualified to what the text
    supports.
  - Call playbook: passwords, one-time codes, and account security
    answers are now never-give with no exceptions; a Legal note on
    recording consent and AI-caller disclosure added; transcript
    mishearing caveat added.
  - Platform-terms exposure (LinkedIn ×2, Substack, job portals,
    free/anonymous model endpoints, external AI seats) →
    adopter-responsibility caveats added, including the rule that a
    step a platform's terms prohibit in automated form runs in a
    human-operated session instead.
  - Outward scanner reported `RESULT: PASS` under its placeholder
    config → now prints `RESULT: PLACEHOLDER-ONLY` and exits 3;
    documented in its SKILL.md.
  - Watchdog templates: silent-branch log no longer claims
    "responsive"; the probe is honestly relabeled a System Events
    process-visibility check (SKILL.md documents the Automation
    permission and the substitution point); the notifier's default
    SSH key is now a dedicated placeholder path with a restriction
    comment; the restart-request file gained a trust-boundary note;
    RunningBoard/resurrection overclaims narrowed to the observed
    setup.
  - Substack playbook: "flagged browser" routing reworded (standing
    route, owner signs in manually on failure); emailed verification
    links are owner-only (assistant never reads/opens/relays/logs).
  - Google sign-in playbook: passwords and codes are entered by the
    owner in person; persistent-session exposure caveat added;
    session-durability claim qualified.
  - LinkedIn identity: recognition now requires the owner-confirmed
    one-account fact plus a second identifier (profile URL), in both
    LinkedIn playbooks.
  - Scheduled-job worked example: a garbled sentence introduced by an
    earlier fix in this same pass was caught by review and repaired;
    fire-count vs token-savings disclosure added.
- **Notes / triaged non-flags (dispositions):**
  - Legal-name vs preferred-name incident (LinkedIn identity
    playbook): generalized, names no one; the underlying pattern is
    the author's own public byline situation. Accepted as framed.
  - Antigravity's claimed verbatim upstream copyright variants
    (specific years/holder forms) could not be verified against the
    upstream LICENSE files from the material at hand; notices use the
    author names exactly as the upstream works' own attribution lines
    give them. Recorded as unverified, not adopted.
  - Antigravity's broader position against reusing signed-in sessions
    at all conflicts with the documented method of several playbooks;
    not adopted — compliance caveats and human-session fallbacks were
    added instead.
  - Pack title/trademark and Muse-platform-internals notes concern
    text published in the pack's original December 2026 release; a
    non-affiliation line was added to the README.
- **Pre-flight catches (own checks, before the panel):** shellcheck
  clean on all shipped scripts; gitleaks clean over the staged tree;
  outward scan (names, places, IPs, device names, emails) clean over
  every pushed file; README layout duplication found and removed in
  assembly.
- **Final outcome:** flags — all resolved (with the two recorded
  dispositions above). No escalate-to-attorney flag was raised.
