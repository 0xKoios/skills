---
name: work-log
description: >-
  Personal work log kept in one markdown file: tasks with a status and their
  dated history, grouped by sprint or month. Use when the user adds, starts,
  finishes, drops, reorders or waits on a task; says they finished or are
  blocked on something; wants to log a note, a decision, an idea or what they
  just did in this chat; asks for a standup; asks "where was I" or what is
  pending; asks how far a task or ticket has got or wants an update drafted
  for a ticket; or wants to fill in days they forgot to log from git, GitHub
  or Azure DevOps.
license: MIT
---

# Work log

Keep one person's **tasks** and their **history** in a single markdown file, driven entirely from chat. The user should never need to open the file, but when they do, it must read at a glance.

## 1. Before anything else

1. **Read config** — `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`). Missing → run `workflows/setup.md` first; never guess the log path. A missing field counts as `not set yet` (`Status words` → the default words); an older config with `ADO org` and `ADO project` but no `Tracker` is completed per `workflows/setup.md` (Existing config).
2. **Read the log** at `Log path`. File missing → `workflows/setup.md` creates it.
3. **Today** is the local date of the machine you run on.

Done when config and the current log are in hand.

## 2. File format

````markdown
# Work Log

## Sprint 5 — 2027-01-05 to 2027-01-18
Goal: finish DQ checks, migrate inventory

### [4821] DQ check sales table
Status: **Doing** · Updated: 2027-01-06
- 2027-01-05 Delivered: null rule covers 5/5 tables → PR #24
- 2027-01-06 Idea: dbt tests could replace the DQ DAG
- 2027-01-07 Meeting: null customer_id with CRM team (Aom, Bank)
  - Cause: CRM export runs at 02:00, new customers finish syncing at 03:30
    ```
    02:00  CRM export ──► silver.sales   (new customers have no id yet)
    03:30  CRM sync done
    ```
  - Decided: move the export to 04:00
  - Action items:
    - Bank: change the export schedule by 2027-01-08
    - me: check that Monday's load (2027-01-11) has no nulls

### Prod service account
Status: **Waiting on** · Waiting on: infra team · Since: 2026-12-18
- 2027-01-06 chased in the team channel again

### [4840] Fix failed nightly load
Status: **Next**

### Collaboration
- 2027-01-06 helped BI team with a slow query: no partition filter

### Learned
- 2027-01-07 dbt `--defer` reuses prod state, so no full build is needed

## Sprint 4 — 2026-12-22 to 2027-01-04
Goal: DQ checks + start inventory

### [4821] DQ check sales table
Status: **Carried over → Sprint 5** · Updated: 2026-12-26
- 2026-12-23 Delivered: row-count check vs SSIS → 3/3 tables match → PR #18
- 2026-12-24 Decided: null customer_id → "UNKNOWN" in silver

### Prod service account
Status: **Carried over → Sprint 5** · Waiting on: infra team · Since: 2026-12-18
- 2026-12-18 Blocked: need prod SA before deploying DQ DAG

### [4815] Load customer dim
Status: **Done**
- 2026-12-22 Delivered: customer dim live in prod → PR #12

[4815]: https://dev.azure.com/contoso/Migration/_workitems/edit/4815
[4821]: https://dev.azure.com/contoso/Migration/_workitems/edit/4821
[4840]: https://dev.azure.com/contoso/Migration/_workitems/edit/4840
````

- **Fixed headings, always in English:** `# Work Log`; `## Sprint N — YYYY-MM-DD to YYYY-MM-DD` with an optional `Goal: <text>` line; `### <task title>` or `### [id] <title>`; and the sections `### Meetings`, `### Collaboration`, `### Learned`, `### Notes`. You find your place by these; never rename or translate them.
- **No sprints configured** (`Sprint length (days)` or `Sprint 1 start` is `not set yet`): use `## YYYY-MM` instead of `## Sprint N — …`, with no `Goal:` line. Everything below about sprints applies to months.
- **Order:** newest sprint first. Inside a sprint: tasks by status — doing, waiting, not started, then done / dropped / carried over as one group — then the sections in the order `### Meetings`, `### Collaboration`, `### Learned`, `### Notes`, each added with its first line and never carried to a new sprint. An old `### Misc` is read as `### Notes`; new lines never go there. The order of not-started tasks is their priority (top first); otherwise keep the existing order.
- **Task block:** `### <title>`, or `### [id] <title>` when it has a ticket; one field line; then dated lines oldest first. The task's title is the heading text after the ticket; titles are unique within a sprint.
- **Field line:** fields joined by ` · `; `Status: **<word>**` first, then only the ones that apply, in this order: `Waiting on: <who or what>` and `Since: YYYY-MM-DD` (only while waiting), `Updated: YYYY-MM-DD` (the last time the user posted an update into the ticket). Read `|` or `-` between fields too.
- **Status words:** six fixed meanings — not started, doing, waiting, done, dropped, carried over — shown with the words in `Status words` from config (default `Next / Doing / Waiting on / Done / Dropped / Carried over`). Carried over is always written `<word> → Sprint N` (or `→ YYYY-MM`). A status is read only after `Status:`; a line prefix only after a date, so a word like `Blocked` can be both.
- **Dated line:** `- YYYY-MM-DD <text>` with the full date. An optional prefix after the date — `Delivered:`, `Decided:`, `Blocked:`, `Idea:`, `Dropped:` or `Meeting:` — chosen from what the user said; they don't need to type one (a prefix they did type is used once, not doubled). No prefix = a plain note. A `Delivered:` line may carry `→ result → evidence` when known; either part may be missing (`→ PR #24` alone is evidence).
- **Entries:** one thing said is one entry: a single dated line, however many sentences it takes. Never shorten the user's words or split one message into several lines; separate lines only for unrelated things, or a list the user typed as a list. Only drop words addressed to you ("log this"). An entry longer than about three sentences, or with several points, gets a short title line and **Details**: use the user's first sentence as the title when it works as one; otherwise write a short title yourself, write directly, and quote the title in the report so they can correct it.
- **Details:** lines indented two spaces under a dated line belong to it: sub-bullets, plain paragraphs or fenced code blocks (SQL, commands, a diagram). The dated line is the entry's title line. Text the user typed goes into details as typed.
- **Diagrams** go in details. Draw them in ASCII by default, inside a plain fenced code block so they read in any editor and keep their alignment in previews; a fenced `mermaid` block only when the user asks for Mermaid. A diagram you draw is text you composed (**Confirm rewrites**). Images (screenshots, draw.io or Excalidraw exports) the user gives you go into an `attachments/` folder next to the log as `YYYY-MM-DD-<short-name>.<ext>`, linked in details as `![<short name>](attachments/<file>)`; you never draw images yourself.
- **Ticket** (optional): an id from the user's tracker ("4821", "#4821", "AB#4821", "PROJ-123" → the id). Write it at the front of the heading, `### [id] <title>`, and keep one link definition `[id]: <url>` per ticket at the end of the file, sorted, where the url is `Ticket link` from config with `{id}` replaced. `Ticket link` is `not set yet` → collect it per `workflows/setup.md` (Tracker — on first need); it is `none` → write the bare id (`### 4821 DQ check sales table`) and no definition. Ids inside line text stay plain.
- **Upgrade on touch:** a bare id in a heading you write becomes `[id]` with its definition once `Ticket link` is set. An old field-line `Ticket: [id]` (older logs) still counts; when you write to that block — any change to that block (a line, status, rename); reading it is not — move it to the front of the heading.
- **Content stays as typed**, in whatever language the user wrote. Do not translate it.

## 3. Rules

| Rule | Criterion |
|---|---|
| **Write directly** | Task changes and lines the user dictated are written at once, then reported in one line ("Started *DQ check sales table*."). No confirmation. |
| **Confirm rewrites** | Text you composed yourself (a summary of the session, backfilled lines) is shown first and you ask in plain words whether to save it. Any clear agreement counts; apply their edits, then write. |
| **No invented numbers** | Numbers come from the user or from a source you read (commit, PR, work item). Otherwise leave them out. |
| **Log is append-only** | Dated lines and their details are added, never changed or deleted unless the user asks. Field lines and block order change freely. |
| **Current sprint only** | New lines go to a block in the current sprint (or month). A past sprint changes only through backfill, the carried-over status at rollover, and a rename the user asks for (applied to every block of the task, keeping each `[id]`). |
| **Moves keep every line** | Moving a block (status change, reorder, rollover) moves the heading, field line and all its dated lines with their details: it goes to the end of its new group (not-started tasks keep their priority order; a block set to carried over stays where it is); count them before and after; the block must have the same number of lines in its new place. |
| **Repair in place** | A fixed heading, a section heading over its lines, or a link definition is missing (the file was hand-edited) → recreate it in its fixed place. Never append at the end of the file instead. |
| **Ambiguous target** | A request matches more than one task ("done DQ" with two DQ tasks) → ask which one and change nothing until answered. Exception: "done" or "wait" with exactly one match among doing tasks takes that one. |

## 4. Daily operations

**Current sprint:** the sprint containing today. A request that writes nothing and finds its heading missing reads the newest sprint as current (read-only requests never roll over).

**Finding a task:** by ticket id first ("start 4821"), then by exact title, then by a clear partial title in the current sprint. One task can have blocks in several sprints (carried over); they are one task. A block in the current sprint is the one you write to: the task is only in past sprints → open a block for it in the current sprint with the same title (character for character), ticket and the status of its newest block (the one a carried-over label points to). A rename applies to every block of the task.

- **Add task** → new block with the not-started word, at the end of the not-started group. "Urgent" or "ASAP" → put it at the top of the not-started group instead. Given only a ticket id ("add 4830"): `Tracker` or `Ticket link` is `not set yet` → collect them first (§2), then: `Tracker` is `Azure DevOps` and `ADO org` / `ADO project` are set → read its title with `az boards work-item show --id <n> --org <ADO org> --query 'fields."System.Title"' -o tsv` (read-only); any other tracker, `none`, `az` missing, not signed in or no such item → ask for a short title once.
- **Reorder** → "move X to the top" or "X before Y" reorders not-started tasks. Report the new top three.
- **Start** → status doing, and a line `- <today> Started`.
- **Wait / blocked on someone** → status waiting, `Waiting on: <who or what>`, `Since: <today>`, and a `Blocked: <what it waits on>` line. No matching task → open a new waiting block in the user's words.
- **Unblocked** (they got what they waited for: "infra granted the SA", "unblocked") → status doing, remove `Waiting on:` and `Since:`, and add a plain line saying what unblocked it. Any status change away from waiting removes `Waiting on:` and `Since:`, except carried over: a carried-over block keeps `Waiting on:` and `Since:` as a record.
- **Done** → "done <task>" closes the task: status done and a `Delivered: <what they said was done, or the title>` line. Then, unless their words already state a result, ask **once**: "What changed, or how could someone see it?" Add the answer as `→ result → evidence`; no answer → leave the line as is. A step finished inside a task ("finished the null rule for 4821") is only a `Delivered:` line; the task stays open. Unsure which one they meant → ask. Nothing matches → open a block with status done and that line.
- **Drop** → status dropped and a `Dropped: <reason>` line (`Dropped:` alone when no reason is given).
- **Note / decision / blocker / idea / meeting** the user states → one entry with the matching prefix (none for a note; see **Entries** in §2), placed by the first rule that fits:
  1. About an existing task → that task (a meeting about it too).
  2. Work that will take more than a day, has a result, could get blocked, or is a second line about the same thing as a line in the current sprint's `### Notes` → a task, with no ticket if it has none (start it unless it is for later). Moving that earlier line into it needs the user's yes (lines in past sprints never move); ask in the report. Not sure whether it is a task → ask once: "New task, or a note?"
  3. A meeting → `### Meetings`.
  4. Done for or with other people — helping, reviewing, mentoring, pairing, interviewing, improving a team process → `### Collaboration`.
  5. Something learned — read, studied, a new skill or tool, a gotcha → `### Learned`.
  6. Anything else — a link, `Off` for leave (dated on the day off, `Off (half day)` when partial), an `Idea:` not about a task → `### Notes`.
  Lines in a section are kept oldest first.
  Something to do later ("need to…", "want to try…") is a not-started task; a vague wish is an `Idea:`. On-call is one task per rotation (`On-call week of YYYY-MM-DD`, the rotation's first day, else the Monday of this week; doing) with a line per page. Do not log routine ceremonies (standups, planning, retros) or admin (expenses, access requests) unless the user asks or something was decided. Log a 1:1 only when asked: decisions and action items in `### Meetings`, never what was said.
- **"Log what we just did"** → one entry per task the session touched: a title line, then details — what was found, what was decided (as `Decided:` sub-bullets), what is still open, and a diagram when it explains better than words — then **Confirm rewrites**.
- **Meeting notes / MoM** ("log this meeting for 4821", then notes, usually recalled from memory) → rewrite them as one `Meeting: <topic> (<people>)` title line with details in this order, leaving out parts the user did not mention: what was discussed or found, `Decided:` points, `Action items` (who, what, by when). Names, dates and numbers only from what the user said; relative dates ("this Friday") become full dates you show; anything unclear → ask once, then leave it out. Put it in the task it is about, else in `### Meetings`, then **Confirm rewrites**. In the same message offer, without writing it yet, each of the user's own action items as a new not-started task, titled with its due date when given (`Add retry with backoff (by YYYY-MM-DD)`) and no ticket of its own; other people's action items and the decisions stay in the meeting only. "Keep it as I wrote it" → store their text as details unchanged under a title line.
- **Task status** ("how far is 4821", "4821 ไปถึงไหนแล้ว") → the task's status and fields from its newest block, then every dated line from all its blocks, oldest first, then the ticket link once; details are shown under their line. Reply in `Output language`; quoted lines stay as typed. Write nothing.
- **Ticket update draft** ("draft a comment for 4821") → from all the task's blocks, take the lines dated on or after the newest `Updated:` among them (all lines when there is none), skipping `Started`; none → say there is nothing new since that date. Use details as source too, but never copy a diagram. Write a short update for the team in `Output language` and show it for the user to paste into the ticket. It may propose a change to the ticket (scope, acceptance criteria) from an `Idea:` or `Decided:` line; you never edit the ticket. You never post to the tracker yourself, even if asked: say so and hand over the text. When the user says they posted it → set `Updated: <today>` on the task's current block and report it in one line.
- **Ideas** ("what ideas are open") → list `Idea:` title lines, newest first, each with its date and task title (or Notes). Write nothing.
- **"Where was I" / "what's pending"** → doing tasks, waiting tasks with days since `Since`, the first three not-started tasks, and the latest three dated lines (title line only, skipping `Idea:` and `Started`). Write nothing.

Done when the file reflects the request and the user has the one-line report.

## 5. Standup

On "standup" (or "daily", "scrum update"), write nothing and output, in `Output language`:

- **Yesterday:** first drop `Idea:` lines, `Started` lines and notes that are not about work; then take the lines from the most recent day **before today** with a line that survives, from every block of any sprint plus `### Meetings` and `### Collaboration` (not `### Learned` or `### Notes`), grouped by task title (with the ticket id in front), rewritten as short phrases from the title line only. Label it with its date when that day is not the previous working day ("Last logged (2026-12-30):"). No earlier dated line → say nothing was logged and offer backfill (`workflows/backfill.md`). Never fill it from today.
- **Today:** doing tasks, then the first two not-started tasks; an `Off` line dated today → just say they are on leave today (`Off (half day)` → say so, then list as usual).
- **Blockers:** waiting tasks with days since `Since` ("waiting on infra team for prod service account, 20 days"), plus `Blocked:` lines from today and that most recent day on tasks that are not waiting.

Keep ticket ids, as plain ids without the link, at the front of the items they belong to. Keep it pasteable: three labeled lines or short bullet groups, no headings. An empty part says `none`.

Done when the user has the standup text and the file is unchanged.

## 6. Sprints and months

- **Sprint number and dates** from config: sprint `k` starts at `Sprint 1 start + (k − 1) × length` (k may be ≤ 0 for dates before sprint 1); end = start + length − 1 calendar day.
- **Rollover:** on the first write on or after the current sprint's start date when its heading does not exist yet:
  1. Add `## Sprint N — start to end` above the newest sprint. Finish steps 2–3 and the user's request first, then ask for a one-line goal and add it after the heading when given (skipped → no `Goal:` line); the question never holds up the request.
  2. For each block in the newest earlier sprint whose status is not started, doing or waiting: a not-started block with no dated lines and no block in an earlier sprint → move it whole into the new sprint (keeping not-started order); otherwise set its status to `<carried over word> → Sprint N` and open a block in the new sprint with the same title, ticket, status and the fields `Waiting on:`, `Since:` and `Updated:` when present (carried as they are). No dated line is ever copied, and no `Started` line is added.
  3. Several sprints skipped → roll straight into the current sprint; create no empty sprints in between.
  Sections (`### Meetings`, `### Collaboration`, `### Learned`, `### Notes`) stay in their sprint.
- **No sprints configured:** the same at the first write in a new month, with `## YYYY-MM`.
- **Writing to a past sprint** (backfill): see `workflows/backfill.md`; missing sprint headings are inserted in date order, newest first, never at the top unless newest.

## 7. Workflows

| When | Open |
|---|---|
| Config missing, log missing, or the user wants to change path, sprint settings, language, tracker or status words | `workflows/setup.md` |
| Fill in days that were not logged, from git, GitHub or Azure DevOps | `workflows/backfill.md` |
