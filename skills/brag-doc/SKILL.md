---
name: brag-doc
description: >-
  Brag document of impact entries (action → result → evidence). Use when the
  user wants a sprint, month or quarter of their work log summarized into brag
  entries, asks for something to be written as a brag entry, wants
  accomplishments for a past period added to their brag doc, or is preparing
  a performance review, self-review or promo packet.
license: MIT
---

# Brag doc

Help one person keep a **Brag document**: a markdown file of accomplishments, each written as action → result → evidence, ready to read before a 1:1 or to reuse in a review or résumé.

## 1. Before anything else

1. **Read config** — `~/.config/brag-doc/config.md` (Windows: `%USERPROFILE%\.config\brag-doc\config.md`). Only the old `~/.config/brag-docs/config.md` exists → move it to the new path, tell the user in one line, and go on. Missing → run **`brag-setup`** (`workflows/brag-setup.md`) first; never guess the brag path. Values marked `not set yet` are collected the first time a workflow needs them.
2. **Open the matching workflow** (table below) and follow it. Rules in §2 bind every workflow.

Done when config is in hand and the workflow file is open.

## 2. Rules

| Rule | Criterion |
|---|---|
| **Entry** | Draft **Entries** per `references/evidence-and-categories.md` (terms: `GLOSSARY.md`). |
| **No invented numbers** | Numbers, names and links come from the user or from a source you read (log, commit, PR, work item). A missing one stays missing. |
| **Confirm before writing** | Show the drafts, with evidence gaps labeled, and ask in plain words whether to save them. Any clear agreement counts; apply the user's edits first; a no leaves the file unchanged. |
| **Append-only** | Append to the brag file; change existing lines only when the user asks. |
| **Report** | After a write: one line saying what was added and under which heading, plus one next step. |
| **Output language** | Write entries and review packs in `Output language` from config, whatever language the source notes are in. |

## 3. The brag file

```markdown
# Brag Doc

## Sprint 4 — 2026-12-22 to 2027-01-04
<!-- summarized through 2026-12-23 -->
- shipped | Added row-count checks against SSIS → 3/3 tables match → PR #18

## 2026-11
- collaboration | Paired with infra on image build → team can run bcp → (evidence needed)
```

- **Heading for a date** (every workflow uses this rule): if `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`) exists with `Sprint length (days)` and `Sprint 1 start` set, the date's sprint as `## Sprint N — YYYY-MM-DD to YYYY-MM-DD` (sprint `k` starts at `Sprint 1 start + (k − 1) × length`, ends `length − 1` days later); otherwise `## YYYY-MM`. A date in a `## YYYY-MM` part of the work log keeps `## YYYY-MM`. Newest heading first, ordered by start date; new entries go at the end of their heading.
- `<!-- summarized through YYYY-MM-DD -->` sits right under a heading written by **brag-summarize**: the last log day already turned into entries.
- Entries use the one-liner format from the evidence reference.
- File missing at `Brag path` → create it with `# Brag Doc` on the first write.

## 4. Workflows

| When | Open |
|---|---|
| Set up the brag doc; config missing; path or language changed | `workflows/brag-setup.md` |
| Summarize a sprint or date range of the work log into **Entries** | `workflows/brag-summarize.md` |
| Turn something the user just described into **Entries** | `workflows/brag-capture.md` |
| Add accomplishments for a past period from memory or git/GitHub/Azure DevOps | `workflows/brag-backfill.md` |
| Prep a performance review, self-review or promo packet | `workflows/brag-review.md` |

## 5. Reference

- Domain terms: `GLOSSARY.md`
- When drafting **Entries**: `references/evidence-and-categories.md`
