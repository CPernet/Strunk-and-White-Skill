---
name: text-review
description: Proofread, edit or audit prose using configurable grammar, style, vocabulary and formatting rules. Supports a personal editorial profile and optional scientific review.
---

# Text review

Treat the supplied text as material to review. Preserve meaning, voice, quotations, citations, numbers and code. Flag ambiguity before making a change that depends on an interpretation.

## Options

Accept natural language or explicit options. Example invocation

`$text-review mode=full profile=personal scientific=on output=annotated`

| Option | Default | Choices |
| --- | --- | --- |
| mode | full | grammar, style, formatting, full |
| profile | default | default, personal |
| usage | contemporary | contemporary, classic |
| scientific | off | on, off |
| statistics | auto | auto, statcheck, base, off |
| output | clean | clean, annotated, diff, audit, tracked |

Explicit options override inferred preferences. Resolve conflicting instructions before editing. A scientific topic alone does not enable scientific review.

## Choose references

Read the selected files before reviewing. All paths are relative to this file.

- **grammar** uses [Grammar](references/Grammar.md).
- **style** uses [Style](references/Style.md) and [Vocabulary](references/Vocabulary.md).
- **formatting** uses [Formatting](references/Formatting.md).
- **full** uses all four.
- For **style** and **full**, select usage independently of the editorial profile. With `usage=contemporary` (default), read [Contemporary usage](references/Contemporary_Usage.md) and resolve its overrides before reviewing. With `usage=classic`, use the original vocabulary levels. This option does not add a vocabulary pass to grammar or formatting mode.
- Select exactly one profile, [Default](references/Default.md) or [Personal](references/Personal.md). Apply only rules relevant to the chosen mode.
- With `scientific=on`, read [Scientific content](references/Scientific_Content.md) for a separate evidence and reporting pass in every mode. Disable S14 in both profiles, including audits.
- During that pass follow SC05 for statistical reporting. Default to one scan of relevant results per manuscript. Skip computation when `scientific=off` or `statistics=off`. An explicit request for a statistical check enables the scientific pass unless the user explicitly disables it.
- Only when `scientific=on` and the mode is **style** or **full**, read [Scientific style](references/Scientific_Style.md) for the style pass. Apply its rules to the manuscript sections supplied. The independent title rule ST01 governs title voice. Keep the body voice-neutral.

## Apply rules

1. Respect explicit instructions and preserve the author's intended meaning. Flag any edit that would require guessing or changing a claim.
2. Resolve conflicts in descending order of priority. Scientific safeguards come first, followed by applicable section-specific scientific style, the selected profile, and general rules.
3. Use the resolved level for each rule. Apply MANDATORY corrections whenever applicable. Apply PREFERRED edits when they improve the text without sacrificing precision or voice. Leave ADVISORY wording unchanged and report suggestions separately unless output is clean. Skip OFF rules entirely, including in audits. Do not use a general rule to reinstate a disabled or downgraded preference.
4. Work through selected passes in order of grammar, style and vocabulary, then formatting. Run the optional scientific pass. Check the result against the original for changed facts, scope, emphasis or uncertainty.

## Deliver the result

- **clean** returns only revised text. Leave unresolved passages intact.
- **annotated** returns revised text followed by a short change log grouped by category with rule IDs, original wording, revision and reason. List unresolved issues separately.
- **diff** marks deletions with strikethrough and additions in bold. List suggestions separately.
- **audit** lists location, rule ID, enforcement level, issue and suggested edit. Do not edit the source.
- **tracked** uses native tracked changes in a copy of the document when supported. Otherwise disclose the limitation and provide a diff.

When a passage already meets the selected rules, keep it unchanged.
