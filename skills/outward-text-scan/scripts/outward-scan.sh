#!/usr/bin/env bash
# outward-scan.sh — mechanical preflight for ANY text a third party will read
# (email, message, post, article, deliverable — no short-text exception).
#
# FAIL terms block presenting the text as ready (exit 1).
# WARN terms are counted for a human look.
#
# Usage:
#   outward-scan.sh <file> [file...]
#   outward-scan.sh -                     (read stdin)
#   outward-scan.sh --config my-terms.conf <file>
#
# Matching is case-insensitive and wrap-aware: the text is
# whitespace-normalized to a single line before scanning, so a phrase
# split across lines and a Title Case heading match the same as inline
# body text. Counts are occurrences ("hit(s)"), not lines.
# Consequences, by design: terms are whitespace-normalized the same
# way (a term's space/tab runs collapse to one space); ^ and $ in a
# term anchor to the start/end of the whole normalized text, not to
# lines; normalization covers ASCII whitespace only (a non-breaking
# space inside a phrase will not match a regular space); and case
# folding of non-ASCII letters follows the locale — use a UTF-8
# locale if your terms contain them.
#
# Terms file format (see scan-terms.example.conf):
#   [fail]            starts the FAIL section
#   [warn]            starts the WARN section
#   <grep -E regex>   one term per line; blank lines and #-comments ignored
# Default config: ./scan-terms.conf if present, else the example config
# shipped beside this script (so a fresh clone runs, with placeholder terms).
set -u

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config=""
files=()
while [ $# -gt 0 ]; do
  case "$1" in
    --config) if [ $# -lt 2 ] || [ -z "$2" ]; then echo "ERROR: --config needs a non-empty file argument" >&2; exit 2; fi; config="$2"; shift 2 ;;
    *) files+=("$1"); shift ;;
  esac
done
using_placeholder=0
if [ -z "$config" ]; then
  if [ -f "./scan-terms.conf" ]; then config="./scan-terms.conf";
  elif [ -f "$script_dir/../scan-terms.conf" ]; then config="$script_dir/../scan-terms.conf";
  else config="$script_dir/../scan-terms.example.conf"; using_placeholder=1; fi
fi
if [ ! -f "$config" ]; then echo "ERROR: terms config not found: $config" >&2; exit 2; fi
if [ ! -r "$config" ]; then echo "ERROR: terms config not readable: $config" >&2; exit 2; fi
if [ "$using_placeholder" -eq 1 ]; then
  echo "WARNING: *** No scan-terms.conf found — using the bundled PLACEHOLDER example config ($config). Its terms are generic placeholders, NOT your real scan terms. Copy scan-terms.example.conf to scan-terms.conf and replace every term with your own. ***" >&2
fi
if [ ${#files[@]} -eq 0 ]; then echo "Usage: outward-scan.sh [--config CONF] <file...|->" >&2; exit 2; fi

fail_terms=(); warn_terms=(); section=""
while IFS= read -r line || [ -n "$line" ]; do
  trimmed="$(printf '%s' "$line" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')"
  case "$trimmed" in
    ""|\#*) continue ;;
  esac
  lower="$(printf '%s' "$trimmed" | tr '[:upper:]' '[:lower:]')"
  case "$lower" in
    "[fail]") section="fail"; continue ;;
    "[warn]") section="warn"; continue ;;
  esac
  case "$trimmed" in
    "["*"]") echo "ERROR: unknown section header in terms config $config: $trimmed" >&2; exit 2 ;;
  esac
  if [ -z "$section" ]; then
    echo "ERROR: term before any [fail]/[warn] section header in terms config $config: $trimmed" >&2; exit 2
  fi
  # Normalize the term's whitespace like the text's, so a term typed
  # with a double space or a tab still matches its normalized text.
  trimmed="$(printf '%s' "$trimmed" | tr -s '[:space:]' ' ')"
  if [ "$section" = "fail" ]; then fail_terms+=("$trimmed");
  elif [ "$section" = "warn" ]; then warn_terms+=("$trimmed"); fi
done < "$config"
if [ $(( ${#fail_terms[@]} + ${#warn_terms[@]} )) -eq 0 ]; then
  echo "ERROR: no terms loaded from terms config $config — refusing to report a scan with zero terms" >&2; exit 2
fi

if [ "$using_placeholder" -eq 1 ]; then
  echo "Terms config: $config (PLACEHOLDER) (${#fail_terms[@]} FAIL, ${#warn_terms[@]} WARN)"
else
  echo "Terms config: $config (${#fail_terms[@]} FAIL, ${#warn_terms[@]} WARN)"
fi
status=0
for f in "${files[@]}"; do
  tmp_stdin=""
  if [ "$f" = "-" ]; then
    # Slurp stdin once: re-reading /dev/stdin per term hits EOF after the
    # first term and silently reports 0 for every later term.
    tmp_stdin="$(mktemp)"
    cat > "$tmp_stdin"
    src="$tmp_stdin"; label="(stdin)"
  else
    src="$f"; label="$f"
    if [ ! -f "$src" ]; then echo "ERROR: input file not found: $src" >&2; exit 2; fi
  fi
  if [ ! -r "$src" ]; then echo "ERROR: input file not readable: $src" >&2; [ -n "$tmp_stdin" ] && rm -f "$tmp_stdin"; exit 2; fi
  # Whitespace-normalized copy: every run of whitespace (including
  # newlines) becomes one space, so wrapped phrases match.
  norm="$(mktemp)"
  if ! tr -s '[:space:]' ' ' < "$src" > "$norm"; then
    echo "ERROR: could not normalize $label - scan aborted, no result" >&2
    rm -f "$norm"; [ -n "$tmp_stdin" ] && rm -f "$tmp_stdin"; exit 2
  fi
  # Trim the ends: the trailing newline became a trailing space,
  # which would stop a $-anchored term from ever matching.
  norm_trim="$(mktemp)"
  sed 's/^ *//; s/ *$//' "$norm" > "$norm_trim" && mv "$norm_trim" "$norm"
  echo "== $label"
  for t in "${fail_terms[@]}"; do
    grep -acE -i -e "$t" -- "$norm" >/dev/null 2>&1; grc=$?
    if [ $grc -gt 1 ]; then echo "ERROR: grep failed (exit $grc) for term /$t/ on $label - scan aborted, no result" >&2; rm -f "$norm"; [ -n "$tmp_stdin" ] && rm -f "$tmp_stdin"; exit 2; fi
    n=$(grep -aoE -i -e "$t" -- "$norm" 2>/dev/null | wc -l | tr -d ' ')
    echo "  FAIL-term  /$t/ : $n hit(s)"
    [ "${n:-0}" -gt 0 ] && status=1
  done
  for t in "${warn_terms[@]}"; do
    grep -acE -i -e "$t" -- "$norm" >/dev/null 2>&1; grc=$?
    if [ $grc -gt 1 ]; then echo "ERROR: grep failed (exit $grc) for term /$t/ on $label - scan aborted, no result" >&2; rm -f "$norm"; [ -n "$tmp_stdin" ] && rm -f "$tmp_stdin"; exit 2; fi
    n=$(grep -aoE -i -e "$t" -- "$norm" 2>/dev/null | wc -l | tr -d ' ')
    echo "  WARN-term  /$t/ : $n hit(s)"
  done
  rm -f "$norm"
  [ -n "$tmp_stdin" ] && rm -f "$tmp_stdin"
done
if [ "$status" -eq 0 ]; then
  if [ "$using_placeholder" -eq 1 ]; then
    echo "RESULT: PLACEHOLDER-ONLY (no FAIL terms in the placeholder config — this is a shape check, not a pass against your real terms)"
    exit 3
  fi
  echo "RESULT: PASS (no FAIL terms)"
else echo "RESULT: BLOCKED (FAIL terms present)"; fi
exit $status
