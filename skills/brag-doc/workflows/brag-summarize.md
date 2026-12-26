# Workflow: brag-summarize

Goal: turn a sprint or date range of the user's work log into **Entries** in the brag file. How: read config (`../SKILL.md` §1); draft with `../references/evidence-and-categories.md`.

## Before reading

1. Read config. Missing → **brag-setup** (`brag-setup.md`) first.
2. **Work log path** `not set yet` → ask for it (collect per **On first need** in `brag-setup.md`), or offer **brag-capture** if the user has no log.
3. **Agree what to summarize**: a sprint ("sprint 3", "last sprint") or a date range. A sprint still running, or a range that reaches today, is fine: summarize up to yesterday (today may still get lines), or through today when the user asks or the sprint has ended; the marker lets a later run pick up the rest.

## Read the log

The log groups tasks under `## Sprint N — YYYY-MM-DD to YYYY-MM-DD` or `## YYYY-MM` headings, newest first. Each task is a `### <title>`, `### [id] <title>` or `### id <title>` (no tracker link) block (older logs may have `Ticket: [id]` in the field line instead) with a `Status: …` field line, optional fields `- Result:`, `- Proof:`, `- Feedback:` and `- Next:`, and a `- Log:` of dated lines `- YYYY-MM-DD <text>`, or a day group: a bare `- YYYY-MM-DD` line with that day's entries indented under it, each dated by the group; non-task lines are in the sections `### Meetings`, `### Collaboration`, `### Learned` and `### Notes` (`### Misc` in older logs, read as Notes). A line may start, after its date, with `Idea:`. **Older blocks** have no fields or `- Log:`: their dated lines sit right under the field line and may start with `Delivered:`, `Decided:`, `Blocked:`, `Dropped:` or `Meeting:` too. Lines indented under a dated line are its details (sub-bullets, text, code or a diagram) and belong to it. Link definitions at the end of the file (`[id]: <url>`) give each ticket's link.

Gather every dated line whose date falls in the part being read, from every block of every sprint, the sections included (a task carried over has blocks in several sprints). Each line inherits the title and ticket of its block. Skip `Idea:` lines and `Started` lines. With each block, take its fields; they have no date and belong to the block's sprint.

1. **Target headings**: a sprint → its heading in the brag file, per **Heading for a date** (`../SKILL.md` §3). A date range → split it by the log's sprints (or by month, when the log uses `## YYYY-MM`); each part gets its own heading.
2. **Skip what is done**: under each target heading in the brag file, `<!-- summarized through YYYY-MM-DD -->` marks the last log day already summarized. Read only lines dated later. "Redo" or "again" from the user (for example after backfilling earlier days) → read the whole part; existing entries stay, and **Skip work already covered** below keeps them from being repeated.
3. **Late fields**: for a block whose entry is already in the brag file, compare `Result`, `Proof` and `Feedback` with that entry. Something new → offer the changed entry line as an update, never a second entry. A block whose only news is `Feedback` on work already in the brag file (any sprint) updates that entry too.
4. No new lines and no late fields → say so and stop.

## Draft

1. **Skip work already covered**: read the entries already under each target heading (from brag-capture or earlier runs) and drop log lines whose work they already describe.
2. **Merge** lines that tell one story — the same work across several days, a `Blocked:` line and the `Delivered:` that cleared it — into one accomplishment. Lines of the same task (same ticket, else same title; sections are not tasks), including blocks split by `Carried over`, are always one story; merge only lines dated inside the part being read — earlier lines stay with their own sprint.
3. **Task blocks with fields**: one entry per task — the action from its title and Log, the result from `Result`, the evidence from `Proof`, then `Feedback` as a quote with its name. Draft one when the block has a `Result` or `Proof`, or is done; otherwise its lines are context. `Next` is never used. Old prefixed lines moved into a Log add to it: a `Delivered:` line's result and evidence count when the fields lack them. Plain lines follow the section rules in the next step.
4. **Older blocks and sections, by prefix**: `Delivered:` lines are the accomplishments; `Decided:` lines give the why and can be results of their own; `Blocked:` lines and notes are context only, never entries on their own — except `### Collaboration` lines (and old `### Misc` lines that say what the user did), which may be entries on their own (`collaboration`), and `### Learned` lines, which may be entries under `growth`; `Dropped:` lines are not entries; the lines of an `On-call week of …` task together make one entry for that rotation (`bugfix`: pages handled and what was fixed), even without `Delivered:`; `Meeting:` lines are context, except a meeting that records a decision or a `me:` action item, which may be an entry. Read details for results and evidence, but never copy a diagram into an entry.
5. **Rewrite** each per **Rewrite a rough note**, in `Output language`. Keep result and evidence already on the line: `→ result → evidence`; a single `→ Y` is evidence when Y is a reference (PR, ticket, dashboard, doc), otherwise the result. Anything missing → ask per the evidence reference (once per entry); still missing → `(result needed)` in the result slot, `(evidence needed)` in the evidence slot.
6. Tag a primary **category** and check **Anti-patterns**.

## Confirm and write

1. Show the drafts grouped by target heading, with gaps labeled and updated entries shown old → new, and ask whether to save them.
2. On agreement, for each target heading: create it if missing (newest first, file created with `# Brag Doc` if needed), append the new entries at its end in date order (oldest first), replace the updated ones in place, and set its marker line to the last log day read — add it right under the heading if absent. Move the marker only when the days read are contiguous with it (they start the day after the current marker, or at the part's first day when there is no marker); a range that leaves a gap writes its entries but keeps the marker where it was.
3. Report: entries added per heading, and the new `summarized through` date.

Done when the entries and markers are written — or the user declined, or there was nothing new.
