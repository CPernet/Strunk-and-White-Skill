# Strunk-and-White

**Review English prose with an editorial policy you can inspect and change.** The `text-review` skill checks grammar, style, vocabulary, and formatting. An optional scientific review covers manuscript structure, claims, and numerical consistency. Only the optional statistical runner requires R.

## How to invoke the skill

| Platform and setup | How to start a review after installation |
| --- | --- |
| [ChatGPT](#install-in-chatgpt) | Ask ChatGPT to use the `text-review` skill by name. |
| [Codex](#install-in-codex) | Type `$text-review` followed by your instructions. |
| [Claude.ai](#use-in-claudeai) | Ask Claude to use the `text-review` skill by name. |
| [Claude Code](#use-in-claude-code) | Type `/text-review` followed by your instructions. |

The [review options](#choose-a-review) are the same across platforms. In examples that start with `$text-review`, replace that prefix with the invocation for your platform.

## Try it on a sentence

```text
$text-review mode=grammar output=annotated

The list of changes are on the last page.
```

The expected correction is “The list of changes **is** on the last page.” The annotation should cite G09 because *list* is the singular subject. For a first review of a longer document, use `output=audit` to see proposed edits before changing the text.

## Install in ChatGPT

1. [Download the repository ZIP](https://github.com/CPernet/Strunk-and-White-Skill/archive/refs/heads/main.zip). Keep `SKILL.md`, `references/`, and `scripts/` together.
2. In ChatGPT, open **Skills** and select **Add > Upload from your computer**.
3. Upload the ZIP. Once the scan finishes, check that `text-review` appears under **Installed**.
4. Attach your manuscript or paste the text into a chat. For example, try this prompt.

> Use the text-review skill with scientific=on, profile=personal, and output=annotated to review the attached manuscript. Explain each change using its rule ID.

Skills and uploads depend on your account and workspace settings. If either is unavailable, follow [Use without installation](#use-without-installation). See [OpenAI's guide to Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) for details.

## Install in Codex

Download and extract the repository or use an existing local checkout. Copy the folder containing [SKILL.md](SKILL.md), [references](references/), and [scripts](scripts/) together. Name the destination folder `text-review`. Choose one location to avoid duplicate entries.

| Scope | Destination |
| --- | --- |
| All your projects | `$HOME/.agents/skills/text-review/` |
| One project | `.agents/skills/text-review/` inside that project's root |

For a personal installation, run one of these examples from the repository root. Both stop if the destination already exists.

**Bash (Linux, macOS, or Git Bash on Windows)**

```bash
(
  set -e
  parent="$HOME/.agents/skills"
  destination="$parent/text-review"
  mkdir -p "$parent"
  mkdir "$destination"
  cp -R SKILL.md references scripts LICENSE NOTICE.md CITATION.cff README.md "$destination/"
)
```

**PowerShell**

```powershell
$destination = Join-Path $HOME '.agents/skills/text-review'
if (Test-Path -LiteralPath $destination) { throw 'A text-review installation already exists.' }
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item -LiteralPath 'SKILL.md','references','scripts','LICENSE','NOTICE.md','CITATION.cff','README.md' -Destination $destination -Recurse
```

Confirm that `text-review/SKILL.md` sits directly beside `text-review/references/`. Start a new Codex chat and select `$text-review`. Restart Codex if the skill does not appear. See the [Codex skills documentation](https://developers.openai.com/codex/skills/) for other installation options.

## Use in Claude.ai

1. In **Settings > Capabilities**, enable **Create and edit files** (also called **Code execution and file creation**). On a managed account, your organisation must allow skills and code execution.
2. Create a folder named `text-review`. Copy `SKILL.md`, the complete `references/` and `scripts/` folders, and the licence and attribution files into it. Compress the folder itself to `text-review.zip`. Open the ZIP and check that it contains `text-review/SKILL.md` and `text-review/references/Grammar.md` with no extra enclosing folder.
3. Open [Plugins](https://claude.ai/plugins) and choose **Add > Upload plugin**. If your sidebar shows **Customize**, use **Customize > Skills > + > Create skill > Upload a skill** instead. Upload the ZIP and check that `text-review` is enabled.
4. Start a chat, attach the manuscript or paste your text, and ask Claude to use the skill. For example, try the following prompt.

> Use the text-review skill with mode=style, scientific=on, and output=audit. Check whether the abstract reports the study design, sample size, and main result. List the applicable rule IDs and leave the manuscript unchanged.

If you have a Git checkout, you can create the ZIP in step 2 from the latest committed files by running this command at the repository root.

```sh
git archive --format=zip --prefix=text-review/ --output=../text-review.zip HEAD
```

The archive appears one directory above the repository. After changing local rules, update the uploaded copy to use them in Claude.ai. See [Anthropic's guide to skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Use in Claude Code

Copy the skill folder into **one** of the following locations. Keep `SKILL.md` and `references/` together directly inside `text-review/`.

| Scope | Destination |
| --- | --- |
| All local projects | `~/.claude/skills/text-review/` |
| Current project | `.claude/skills/text-review/` under the project root |

For a personal installation, run one of these examples from the repository root. Both stop if the destination already exists.

**Bash (Linux, macOS, or Git Bash on Windows)**

```bash
(
  set -e
  parent="$HOME/.claude/skills"
  destination="$parent/text-review"
  mkdir -p "$parent"
  mkdir "$destination"
  cp -R SKILL.md references scripts LICENSE NOTICE.md CITATION.cff README.md "$destination/"
)
```

**PowerShell**

```powershell
$destination = Join-Path $HOME '.claude/skills/text-review'
if (Test-Path -LiteralPath $destination) { throw 'A text-review installation already exists.' }
New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item -LiteralPath 'SKILL.md','references','scripts','LICENSE','NOTICE.md','CITATION.cff','README.md' -Destination $destination -Recurse
```

Open Claude Code in the project containing your draft. Type `/text-review` and supply the review options and filename in the same prompt. Replace `draft.md` with your own file.

```text
/text-review mode=full profile=personal scientific=on output=annotated Review draft.md and return the revision in chat.
```

If the command is missing, check for an extra directory between `text-review/` and `SKILL.md`, then start a fresh session. The local installation is separate from the Claude.ai upload. See [Claude Code's skills documentation](https://code.claude.com/docs/en/skills).

## Use without installation

Open the repository in a file-aware assistant, or attach `SKILL.md` and the relevant reference files. If the assistant cannot follow relative links, supply the referenced files directly. Then give an instruction such as the following.

> Read SKILL.md and follow its linked rules. Review the attached introduction with mode=style, scientific=on, and output=audit. Leave the source unchanged.

## Choose a review

The options below are prompt instructions. Type them in the chat or describe the same choices in ordinary language. Without options, `$text-review` returns clean prose after a full general review.

| Option | Default | Other choices |
| --- | --- | --- |
| `mode` | `full` | `grammar`, `style` (includes vocabulary), `formatting` |
| `profile` | `default` | `personal` uses the project's editable preferences, including British spelling |
| `usage` | `contemporary` | `classic` uses the fourth-edition vocabulary conventions |
| `scientific` | `off` | `on` enables the scientific checks described below |
| `statistics` | `auto` | `statcheck`, `base`, `off` during scientific review |
| `output` | `clean` | `annotated`, `diff`, `audit`, `tracked` |

Use `annotated` for revised text with reasons and rule IDs, `diff` for visible additions and deletions, or `audit` for findings only. With `tracked`, the assistant uses native tracked changes in a copy when supported. Otherwise it provides a diff. Clean output omits advisory comments.

### Example prompts

Attach the document or paste your text after the instruction.

```text
$text-review mode=style usage=classic output=diff
Review the essay and show the edits.
```

```text
$text-review mode=full profile=personal scientific=on output=annotated
Review the abstract against the manuscript. Flag discrepancies in sample size.
```

```text
$text-review mode=style scientific=on output=audit
Check whether the Discussion answers each question in the Introduction.
```

## Scientific writing

Enable `scientific=on` explicitly. A research topic alone does not activate the rules.

- [Scientific content](references/Scientific_Content.md) applies in every mode when enabled. It protects numerical results and the strength of claims, and flags potential interpretation or reporting problems.
- [Scientific style](references/Scientific_Style.md) applies in `style` and `full` modes when enabled. It covers titles, abstracts, introductions, and discussions. The title rule favours active verbs. The body allows either voice, including in Methods and Results.

Supply the relevant sections for cross-checks and any journal instructions that should take precedence. Review the suggested changes before submission. The assistant can check consistency within the supplied material. Independent source verification requires access to the sources.

### Check reported statistics

```text
$text-review scientific=on statistics=auto output=audit
Screen the Results against the Methods. Separate adjusted and unadjusted p-values.
```

The [runner](scripts/Statcheck.R) uses [statcheck](https://cran.r-project.org/package=statcheck) to recalculate p-values for supported APA-style results. See [Nuijten & Polanin (2020)](https://doi.org/10.1002/jrsm.1408). Use an audit or annotated review to see the flags. The skill leaves the original values intact.

Run from the skill root with a UTF-8 text or Markdown file. Text-based PDFs require `pdftools`. Export Word results to plain text first.

```sh
Rscript --vanilla scripts/Statcheck.R results.txt
Rscript --vanilla scripts/Statcheck.R --install results.txt statcheck 0.05 lt two
```

The first command uses existing packages only. The second installs missing dependencies from CRAN if necessary and requires statcheck. The positional settings select the engine, alpha, boundary (`lt` for < or `le` for <=), and tails (`two` or `one`). Defaults are `auto 0.05 lt two`. Standard output contains CSV and diagnostics go to standard error. Use a separate output filename if saving the CSV.

For repeated reviews in an existing R session, source once and pass plain text directly.

```r
review <- new.env()
source("scripts/Statcheck.R", local = review)
review$screen_text("Z = 1.23, p = .03")
```

This example gives a two-sided p of about .219, changing the decision at .05. Verify all reported inputs. The discrepancy alone cannot identify the incorrect value.

In `auto` mode without statcheck, a limited base R screen recognises simple t, F, r, Z, chi-square, and Q reports with an exact statistic, required degrees of freedom, a comma, and a numeric p-value with =, <, or >. It allows for rounding but lacks the package's full extraction logic. It does not support one-sided tests. Check tables, adjusted p-values, resampling methods, and unrecognised formats manually. Zero matches give no assurance of consistency. See [SC05](references/Scientific_Content.md) for details.

Run `Rscript --vanilla tests/Statcheck.R` from the repository root to test the fallback and, when installed, the package integration.

## Customise the rules

Start with [Personal.md](references/Personal.md) for your own preferences and select `profile=personal`. The [default profile](references/Default.md) preserves the author's English variety. The two profiles are mutually exclusive.

The [grammar](references/Grammar.md), [style](references/Style.md), [formatting](references/Formatting.md), and [vocabulary](references/Vocabulary.md) files contain the general rules. Change [Contemporary_Usage.md](references/Contemporary_Usage.md) to adjust modern exceptions without changing classic usage. For example, V053 is advisory in contemporary mode, so a sentence beginning with *However* stays intact.

| Level | Behaviour |
| --- | --- |
| MANDATORY | Apply an applicable correction when the intended meaning is clear. |
| PREFERRED | Edit when it improves the passage without sacrificing precision or voice. |
| ADVISORY | Leave the wording unchanged and suggest an alternative in feedback modes. |
| OFF | Skip the rule, including during audits. |

These are instructions for a language model. Results can vary. Use rule IDs when reporting an unwanted edit or testing a change.

## Licence and citation

Original contributions by Cyril Pernet are licensed under [CC BY 4.0](LICENSE). See [NOTICE.md](NOTICE.md) for source credits, rights, and reuse guidance. For academic citation, use [CITATION.cff](CITATION.cff) and identify the revision you used with `git rev-parse --short HEAD`.

### Statistical checks and acknowledgements

The statistical review follows the approach described by **Michèle B. Nuijten and Joshua R. Polanin** (2020). [“statcheck”: Automatically detect statistical reporting inconsistencies to increase reproducibility of meta-analyses](https://doi.org/10.1002/jrsm.1408). *Research Synthesis Methods*, 11(5), 574–579. [Open access article](https://pmc.ncbi.nlm.nih.gov/articles/PMC7540394/).

**Michèle B. Nuijten and Sacha Epskamp** developed the [statcheck R package](https://cran.r-project.org/package=statcheck). When reporting a package-assisted review, cite the paper and the installed package version. In R, run `citation("statcheck")` and `packageVersion("statcheck")`. When only the independent base R fallback ran, identify it explicitly and credit the methodological paper.
