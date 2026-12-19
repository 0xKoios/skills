---
name: work-log
description: >-
  Personal work log in one markdown file: tasks with a status and dated
  history, grouped by sprint or month. Use when the user starts, finishes, blocks or drops a task;
  logs a note, decision, idea or meeting; asks for a standup or "where was I"; asks
  about a ticket or wants an update drafted for one; or wants to backfill days
  from git, GitHub or Azure DevOps.
license: MIT
---

# Work log

Keep one person's **tasks** and their **history** in a single markdown file, driven entirely from chat. The user should never need to open the file, but when they do, it must read at a glance.

## 1. Before anything else

1. **Read config** — `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`). Missing → run `workflows/setup.md` first; never guess the log path. A missing field counts as `not set yet` (`Status words` → the default words); an older config with `ADO org` and `ADO project` but no `Tracker` is completed per `workflows/setup.md` (Existing config).
2. **Read the log** at `Log path`. File missing → `workflows/setup.md` creates it.
3. **Today** is the local date of the machine you run on.
4. **Current sprint** is the sprint containing today. Its heading missing → a write runs rollover first (`workflows/rollover.md`); a read-only request reads the newest sprint as current and never rolls over.

Done when config and the current log are in hand.

## 2. File format

````markdown
# Work Log

## Sprint 5 — 2027-01-05 to 2027-01-18
Goal: finish DQ checks, migrate inventory

### [4821] DQ check sales table
Status: **Doing** · Updated: 2027-01-06
- 2027-01-05
  - Delivered: null rule covers 5/5 tables → PR #24
  - Idea: dbt tests could replace the DQ DAG
- 2027-01-07 Meeting: null customer_id with CRM team (Aom, Bank)
  - Decided: CRM team owns the fix; silver stays as it is
  - Action items:
    - Bank: move the export to 04:00 by 2027-01-08
    - me: check that Monday's load (2027-01-11) has no nulls
  - Cause: CRM export runs at 02:00, new customers finish syncing at 03:30
    ```
    02:00  CRM export ──► silver.sales   (new customers have no id yet)
    03:30  CRM sync done
    ```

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


### Headings and order

- **Fixed headings**, written exactly as shown, in English: `# Work Log`; `## Sprint N — YYYY-MM-DD to YYYY-MM-DD` with an optional `Goal: <text>` line; task headings; and **the sections** `### Meetings`, `### Collaboration`, `### Learned`, `### Notes`.
- **No sprints configured** (`Sprint length (days)` or `Sprint 1 start` is `not set yet`): `## YYYY-MM` replaces `## Sprint N — …`, with no `Goal:` line. Everything about sprints applies to months.
- **Order:** newest sprint first. Inside a sprint: tasks by status — doing, waiting, not started, then done / dropped / carried over as one group — then the sections in the order above, each added with its first line. The order of not-started tasks is their priority (top first); otherwise keep the existing order. Lines in a section are kept oldest first.

### Task block

- **Heading:** `### <title>`, or `### [id] <title>` when it has a ticket. The task's title is the heading text after the ticket; titles are unique within a sprint.
- **Field line**, right under the heading: fields joined by ` · `, `Status: **<word>**` first, then only the ones that apply, in this order: `Waiting on: <who or what>` and `Since: YYYY-MM-DD` (while waiting, and kept on a carried-over block as a record), `Updated: YYYY-MM-DD` (the last time the user posted an update into the ticket). Read `|` or `-` between fields too.
- **Status words:** six fixed meanings — not started, doing, waiting, done, dropped, carried over — shown with the words in `Status words` from config (default `Next / Doing / Waiting on / Done / Dropped / Carried over`). Carried over is written `<word> → Sprint N` (or `→ YYYY-MM`). A status is read only after `Status:` and a line prefix only after a date, so a word like `Blocked` can be both.
- **Dated lines**, oldest first: entries, and day groups of entries (below).

### Entries

- **Dated line:** `- YYYY-MM-DD <text>` with the full date. An optional prefix after the date — `Delivered:`, `Decided:`, `Blocked:`, `Idea:`, `Dropped:` or `Meeting:` — chosen from what the user said; they don't need to type one, and a prefix they did type is used once. No prefix = a plain note. A `Delivered:` line may carry `→ result → evidence`; either part may be missing (`→ PR #24` alone is evidence). The date is the day the user says it happened ("yesterday", "on Monday" → that date, shown in the report), today by default; a date in a past sprint is placed as backfill places it (`workflows/backfill.md`, **Placement**). An entry dated on a day marked `Off` is written as usual; say so in the report ("2027-01-22 is marked Off").
- **Day group:** a block or section holds one dated line per day. A second entry on the same day turns that day into a group: the bare date `- YYYY-MM-DD` on its own line, then each entry of that day as a sub-bullet indented two spaces, in the order logged, with no date of its own (`- Delivered: …`); a later entry that day joins the end of the group. A day with one entry stays one line. In a group, an entry's details are indented four spaces. Older logs with repeated dates stay as they are; on the next entry for such a day, gather that day's entries into a group. Every rule about dated lines applies to each entry, and an entry's date is its own or its day group's.
- **Verbatim:** one thing said is one entry: a single entry, however many sentences it takes (a long one gets a title line and **Details**), in the user's words and language, kept *verbatim*. Separate entries only for unrelated things, or a list the user typed as a list. Only drop words addressed to you ("log this"); words that only give the date ("เมื่อวาน", "last Friday") become the date.
- **Details:** lines indented two spaces under a dated line belong to it: sub-bullets, plain paragraphs or fenced code blocks (SQL, commands, a diagram); the dated line (in a day group, the entry's own line) is the entry's title line. An entry longer than about three sentences, or with several points, gets a short title line and details: the user's first sentence as the title when it works as one; otherwise a short title of your own (**Confirm composed text**). Text the user typed goes into details verbatim.

### Tickets

- **Ticket** (optional): an id from the user's tracker ("4821", "#4821", "AB#4821", "PROJ-123" → the id), written at the front of the heading, `### [id] <title>`, with one link definition `[id]: <url>` per ticket at the end of the file, sorted; the url is `Ticket link` from config with `{id}` replaced. `Ticket link` is `not set yet` → collect it per `workflows/setup.md` (Tracker — on first need); it is `none` → the bare id (`### 4821 DQ check sales table`) and no definition. Ids inside line text stay plain.
- **Upgrade on touch:** a bare id in a heading you write becomes `[id]` with its definition once `Ticket link` is set.
- **Older logs:** a field-line `Ticket: [id]` still counts as the task's ticket; on any change to that block (a line, status, rename; reading it is not), move it to the front of the heading. An old `### Misc` is read as `### Notes`; new lines go to the sections.
- **Title by id** ("add 4830"): `Tracker` or `Ticket link` is `not set yet` → collect them first; `Tracker` is `Azure DevOps` and `ADO org` / `ADO project` are set → read the title with `az boards work-item show --id <n> --org <ADO org> --query 'fields."System.Title"' -o tsv` (read-only); otherwise, or when `az` is missing, not signed in or finds no such item → ask for a short title once.

## 3. Rules

Two kinds of text reach the file: **dictated** (the user's own words and task changes) and **composed** (anything you wrote yourself: a summary, a title for details, a meeting write-up, a diagram, backfilled lines). Composed text is written *pyramid*-first: the conclusion or decision first, then what supports it; a title you write states the conclusion (a `Meeting:` title names its topic). Write it in the language of the user's words, in active voice, actor first ("vendor raises the limit by 2027-01-22", "added retry to the load"), in short lines, one point per line. Dictated text stays verbatim.

| Rule | Criterion |
|---|---|
| **Write dictated text directly** | Write at once, then report in one line ("Started *DQ check sales table*."). |
| **Confirm composed text** | Show it first and ask in plain words whether to save it. Any clear agreement counts; apply their edits, then write. A short title for details is the exception: write it and quote it in the report. |
| **Numbers from sources** | Numbers come from the user or from a source you read (commit, PR, work item); otherwise leave them out. |
| **Append-only history** | Dated lines and their details are only added; they change or go only when the user asks. Regrouping a day (**Day group**) moves entries without changing their text. Field lines and block order change freely. |
| **Current sprint only** | New lines go to the current sprint. A past sprint changes only through backfill (dated entries included), rollover (the carried-over status, closing an ended on-call rotation, moving a not-started block whole), renaming status words (`workflows/setup.md`), and a rename the user asks for (applied to every block of the task, keeping each `[id]`). |
| **Moves keep every line** | Moving a block (status change, reorder, rollover) moves the heading, field line and all dated lines with their details, to the end of its new group (not-started tasks keep their priority order; a block set to carried over stays where it is). Count its lines before and after: the same number in its new place. |
| **Repair in place** | A fixed heading, a section heading over its lines, or a link definition missing (the file was hand-edited) → recreate it in its fixed place in the file. |
| **Ambiguous target** | A request matches more than one task ("done DQ" with two DQ tasks) → ask which one and change nothing until answered. Exception: "done" or "wait" with exactly one match among doing tasks takes that one. |

## 4. Daily operations

**Finding a task:** by ticket id first ("start 4821"), then by exact title, then by a clear partial title in the current sprint. One task can have blocks in several sprints (carried over); they are one task. You write to its block in the current sprint; the task is only in past sprints → open a block for it in the current sprint with the same title (character for character), ticket and the status of its newest block.

- **Add task** → new block with the not-started word, at the end of the not-started group; "urgent" or "ASAP" → the top of that group. Given only a ticket id → **Title by id** (§2).
- **Reorder** → "move X to the top" or "X before Y" reorders not-started tasks. Report the new top three.
- **Start** → status doing, and a line `- <today> Started`.
- **Wait / blocked on someone** → status waiting, `Waiting on: <who or what>`, `Since: <today>`, and a `Blocked: <what it waits on>` line. No matching task → open a new waiting block in the user's words.
- **Unblocked** (they got what they waited for: "infra granted the SA", "unblocked") → status doing and a plain line saying what unblocked it. Leaving waiting for any status other than carried over removes `Waiting on:` and `Since:`.
- **Done** → "done <task>" closes the task:
  - status done and a `Delivered: <what they said was done, or the title>` line;
  - then, unless their words already state a result, ask **once**: "What changed, or how could someone see it?" and add the answer as `→ result → evidence` (no answer → leave the line as is).
  - A step finished inside a task ("finished the null rule for 4821") is only a `Delivered:` line; the task stays open. Unsure which they meant → ask. Nothing matches → open a block with status done and that line.
- **Drop** → status dropped and a `Dropped: <reason>` line (`Dropped:` alone when no reason is given).
- **Note / decision / blocker / idea / meeting** the user states → one entry with the matching prefix (none for a note), placed by the first rule that fits:
  1. About an existing task → that task (a meeting about it too).
  2. Work that will take more than a day, could get blocked, or is a second line about the same thing as a line in the current sprint's `### Notes` → *promote* it to a task, with no ticket if it has none; start it unless it is for later. Moving that earlier line into it needs the user's yes (lines in past sprints stay put); ask in the report. Not sure whether it is a task → ask once: "New task, or a note?"
  3. A meeting → `### Meetings`. A meeting with decisions or action items is a MoM: follow `workflows/notes.md`.
  4. Done for or with other people — helping, reviewing, mentoring, pairing, interviewing, improving a team process → `### Collaboration`.
  5. Something learned — read, studied, a new skill or tool, a gotcha → `### Learned`.
  6. Anything else — a link, `Off` for leave (dated on the day off, `Off (half day)` when partial), an `Idea:` not about a task → `### Notes`.
- **Kinds of work:**
  - Something to do later ("need to…", "want to try…") is a not-started task; a vague wish is an `Idea:`.
  - On-call, routine ceremonies, admin and 1:1s → `workflows/notes.md` (**Kinds of work**).
- **Ideas** ("what ideas are open") → list `Idea:` title lines, newest first, each with its date and task title (or Notes). Write nothing.
- **"Where was I" / "what's pending"** → doing tasks, waiting tasks with days since `Since`, the first three not-started tasks, and the latest three dated lines (title line only, skipping `Idea:` and `Started`). Write nothing.

Done when the file reflects the request and the user has the one-line report; for a read, the user has the answer and the file is unchanged.

## 5. Workflows

| When | Open |
|---|---|
| Long notes, diagrams, images, "log what we just did", a meeting with decisions or action items (MoM), on-call, ceremonies, 1:1s | `workflows/notes.md` |
| "How far is 4821", or an update to paste into a ticket | `workflows/ticket-update.md` |
| "Standup", "daily", "scrum update" | `workflows/standup.md` |
| A write finds the current sprint's (or month's) heading missing | `workflows/rollover.md` |
| Config missing, log missing, or the user wants to change path, sprint settings, language, tracker or status words | `workflows/setup.md` |
| Fill in days that were not logged, from git, GitHub or Azure DevOps | `workflows/backfill.md` |
