# Workflow: brag-summarize

Goal: turn a sprint or date range of the user's work log into **Entries** in the brag file. How: read config (`../SKILL.md` §1); draft with `../references/evidence-and-categories.md`.

## Before reading

1. Read config. Missing → **brag-setup** (`brag-setup.md`) first.
2. **Work log path** `not set yet` → ask for it (collect per **On first need** in `brag-setup.md`), or offer **brag-capture** if the user has no log.
3. **Agree what to summarize**: a sprint ("sprint 3", "last sprint") or a date range. A sprint still running, or a range that reaches today, is fine: summarize up to yesterday (today may still get lines); the marker lets a later run pick up the rest.

## Read the log

The log groups days under `## Sprint N — YYYY-MM-DD to YYYY-MM-DD` or `## YYYY-MM` headings, newest first, with day headings `### YYYY-MM-DD` and lines starting `done |`, `blocked |`, `decision |` or `note |`. The `## Todo` section is not read.

1. **Target headings**: a sprint → its heading in the brag file, per **Heading for a date** (`../SKILL.md` §3). A date range → split it by the log's sprints (or by month, when the log uses `## YYYY-MM`); each part gets its own heading.
2. **Skip what is done**: under each target heading in the brag file, `<!-- summarized through YYYY-MM-DD -->` marks the last log day already summarized. Read only later days. "Redo" or "again" from the user (for example after backfilling earlier days) → read the whole part; existing entries stay, and **Skip work already covered** below keeps them from being repeated.
3. Nothing new to read → say so and stop.

## Draft

1. **Skip work already covered**: read the entries already under each target heading (from brag-capture or earlier runs) and drop log lines whose work they already describe.
2. **Merge** lines that tell one story — the same work across several days, a `blocked` line and the `done` that cleared it — into one accomplishment. Lines with the same card number (a work-item number right after the marker, linked `done | [4821](…) …` or bare `done | 4821 …`) are always one story.
3. **Use lines by marker**: `done` lines are the accomplishments; `decision` lines give the why and can be results of their own; `blocked` and `note` lines are context only, never entries on their own.
4. **Rewrite** each per **Rewrite a rough note**, in `Output language`. Keep result and evidence already on the line: `→ result → evidence`; a single `→ Y` is evidence when Y is a reference (PR, ticket, dashboard, doc), otherwise the result. Anything missing → ask **once** per entry; still missing → `(result needed)` in the result slot, `(evidence needed)` in the evidence slot.
5. Tag a primary **category** and check **Anti-patterns**.

## Confirm and write

1. Show the drafts grouped by target heading, with gaps labeled, and ask whether to save them.
2. On agreement, for each target heading: create it if missing (newest first, file created with `# Brag Doc` if needed), append the entries at its end in date order (oldest first), and set its marker line to the last log day read — add it right under the heading if absent. Move the marker only when the days read are contiguous with it (they start the day after the current marker, or at the part's first day when there is no marker); a range that leaves a gap writes its entries but keeps the marker where it was.
3. Report: entries added per heading, and the new `summarized through` date.

Done when the entries and markers are written — or the user declined, or there was nothing new.
