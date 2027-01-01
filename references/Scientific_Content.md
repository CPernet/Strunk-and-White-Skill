# Scientific content

## SC01 — Strength of evidence

**Enforcement:** MANDATORY

Preserve the strength and direction of claims. Flag any apparent mismatch between design and causal wording for author review.

**Example:** Keep “was associated with” when the evidence establishes only an association.

## SC02 — Numerical integrity

**Enforcement:** MANDATORY

Preserve values, signs, units, sample sizes, intervals and statistical symbols. Flag discrepancies with both locations. Never guess a correction.

## SC03 — Statistical interpretation

**Enforcement:** ADVISORY

Flag claims of equivalence based solely on a non-significant difference. Ask for the equivalence margin and supporting analysis where relevant.

## SC04 — Methods and sources

**Enforcement:** ADVISORY

Identify missing methodological details needed to interpret a claim. Distinguish internal consistency checks from external verification. Never invent references or imply a source was checked without reading it.

If the identity of an assessor or decision-maker matters for reproducibility and is missing, flag the missing information under SC04. Do not infer the actor.

## SC05 - Statistical reporting consistency

**Enforcement:** ADVISORY

Use the [R runner](../scripts/Statcheck.R) to screen reported combinations of statistics, degrees of freedom, and p-values. Follow Nuijten and Polanin (2020), [doi:10.1002/jrsm.1408](https://doi.org/10.1002/jrsm.1408). This checks internal agreement only. Never change a statistic, degree of freedom, or p-value on the basis of a flag.

### Execution

1. Skip the runner for `statistics=off` or when no test results are present. For `auto`, collect APA-style t, F, r, chi-square, Z, and Q results in one pass. Keep a map to the original locations. Use available text directly, stripping only formatting that interrupts recognition. For Word, use a temporary UTF-8 text export of the relevant paragraphs and table cells. Do not transmit manuscript text to an online checker.
2. Read the Methods for alpha, the decision boundary, direction, and corrections. Use the stated criteria. If absent, label the screening assumptions as two-sided where applicable and p < .05. Separate groups with different settings. For one-sided tests verify the predicted direction manually. Never infer the tail of every test from a single mention.
3. Reuse an active R session when available. Source the runner once in a dedicated environment, then call `screen_text()` on each group. Otherwise locate `Rscript` on PATH or in the installed R bin directory. Invoke it once per group, using the path relative to the skill root. No Jupyter kernel is needed.
4. In a network-enabled hosted execution environment that permits package installation, use `--install` for auto or statcheck, or call `ensure_statcheck()` once in R. This checks for an existing installation first. On a local computer, use existing packages by default. Install locally only when requested. Do not retry failed installations for each group.
5. In auto mode, use statcheck when available and identify the limited base R fallback if used. Explicit `statistics=statcheck` requires the package. Explicit `statistics=base` skips installation. If R is missing, execution fails, or no tests are extracted, state the limitation in feedback modes and review manually. Never report a successful automated check without output.

### Interpret and report

- Check the extracted text against the source, particularly PDF signs, superscripts, inequalities, and table columns. Identify missed tests, including nonstandard notation. An isolated p-value cannot be recomputed.
- Review multiplicity adjustments, corrected degrees of freedom, permutation or bootstrap inference, cluster-level inference, and other departures from the reference distribution before interpreting flags. Set aside noncomparable results. Do not equate an adjusted p-value with an unadjusted tail probability.
- In feedback modes report engine, assumptions, number extracted, number comparable, unresolved mismatches, and potential changes to significance. For each flag give the location, reported expression, computed p, decision impact, and what to verify against the original analysis. Treat NA as unresolved. Preserve the clean-output contract. Use a separate audit when a report is requested.
