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

1. **Read config** — `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`). Missing → run `workflows/setup.md` first; never guess the log path. A missing field counts as `not set yet` (`Status words` → the default words); `ADO org` and `ADO project` without a `Tracker` → complete it per `workflows/setup.md` (Existing config).
2. **Read the log** at `Log path`. File missing → `workflows/setup.md` creates it.
3. **Today** is the local date of the machine you run on.
4. **Current sprint** is the sprint containing today. Its heading missing → a write runs `workflows/rollover.md` first; a read-only request takes the newest sprint as current.

Done when config and the current log are in hand.

## 2. File format

````markdown
# Work Log

## Sprint 5 — 2027-01-05 to 2027-01-18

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

- **Fixed headings**, in English exactly as shown: `# Work Log`, `## Sprint N — YYYY-MM-DD to YYYY-MM-DD`, and **the sections** `### Meetings`, `### Collaboration`, `### Learned`, `### Notes` (an old `### Misc` is read as `### Notes`).
- **No sprints configured** (`Sprint length (days)` or `Sprint 1 start` is `not set yet`): `## YYYY-MM` replaces the sprint heading, and everything about sprints applies to months.
- **Order:** newest sprint first. Inside a sprint: tasks by status — doing, waiting, not started, then done / dropped / carried over as one group — then the sections in the order above, each added with its first line. Not-started tasks are in priority order (top first); other groups keep their existing order.

### Task block

- **Heading:** `### <title>`, or `### [id] <title>` with a ticket. Titles are unique within a sprint.
- **Field line**, right under the heading, joined by ` · ` (read `|` or `-` too): `Status: **<word>**`, then those that apply, in this order: `Waiting on: <who or what>` and `Since: YYYY-MM-DD` (while waiting, and kept on a carried-over block), `Updated: YYYY-MM-DD` (the last time the user posted an update into the ticket).
- **Status words:** six fixed meanings — not started, doing, waiting, done, dropped, carried over — shown with `Status words` from config (default `Next / Doing / Waiting on / Done / Dropped / Carried over`). Carried over is written `<word> → Sprint N` (or `→ YYYY-MM`). A word like `Blocked` is a status after `Status:` and a prefix after a date.
- **Ticket** (optional): each `[id]` has one definition `[id]: <url>` at the end of the file, sorted. Ids inside line text stay plain. Before you write an id that has no definition yet, add a task given only an id, or change a block with a bare id or a `Ticket:` field, read `workflows/tickets.md`.

### Entries

- **Dated line:** `- YYYY-MM-DD <text>`, oldest first in every block and section. The date is the day the user says it happened, shown in the report; today by default. A date in a past sprint → `workflows/backfill.md` (**Placement**). A date marked `Off` → write as usual and say so in the report.
- **Prefix** (optional), chosen from what the user said: `Delivered:`, `Decided:`, `Blocked:`, `Idea:`, `Dropped:` or `Meeting:`; none = a plain note. A prefix they typed is used once. `Delivered:` may carry `→ result → evidence`, or either one alone (`→ PR #24` is evidence).
- **Day group:** a block or section holds one dated line per day. A second entry that day turns it into a group: the bare date on its own line, each entry a sub-bullet under it in the order logged, without its own date, details indented four spaces. Rules about dated lines apply to each entry in a group. Repeated dates in an older log are gathered into a group at the next entry for that day.
- **Verbatim:** one thing said is one entry, however many sentences, in the user's words and language. Split only unrelated things, or a list the user typed as a list. Drop only words addressed to you ("log this") and words that give the date ("เมื่อวาน", "last Friday").
- **Details:** lines indented two spaces under an entry's title line: sub-bullets, paragraphs or fenced code blocks. An entry longer than about three sentences, or with several points, gets a title line — the user's first sentence when it works as one, otherwise a short title of your own — and their text verbatim as details.

## 3. Rules

**Dictated** text is the user's own words and task changes. **Composed** text is anything you wrote: a summary, a title for details, a meeting write-up, a diagram, backfilled lines. Write composed text *pyramid*-first (the conclusion or decision, then its support; a title states the conclusion, a `Meeting:` title names its topic), in the language of the user's words, active voice, actor first ("vendor raises the limit by 2027-01-22", "added retry to the load"), one point per short line.

| Rule | Criterion |
|---|---|
| **Write dictated text directly** | Write at once, then report in one line ("Started *DQ check sales table*."). |
| **Confirm composed text** | Show it first and ask in plain words whether to save it. Any clear agreement counts; apply their edits, then write. Exception: a short title for details is written, then quoted in the report. |
| **Numbers from sources** | Numbers come from the user or from a source you read (commit, PR, work item); otherwise leave them out. |
| **Append-only history** | Dated lines and their details are only added; they change or go only when the user asks. Gathering a **Day group** moves entries without changing their text. Field lines and block order change freely. |
| **Current sprint only** | New lines go to the current sprint. A past sprint changes only through backfill (dated entries included), rollover, renaming status words (`workflows/setup.md`), and a rename the user asks for (applied to every block of the task, keeping each `[id]`). |
| **Moves keep every line** | A moved block takes its heading, field line and all dated lines with details to the end of its new group (not-started tasks keep their priority order; a block set to carried over stays where it is). Count its lines before and after: the same number. |
| **Repair in place** | A fixed heading, a section heading over its lines, or a link definition missing (the file was hand-edited) → recreate it in its fixed place. |
| **Ambiguous target** | A request matches more than one task → ask which one and change nothing until answered. Exception: "done" or "wait" with exactly one match among doing tasks takes that one. |

## 4. Daily operations

**Finding a task:** by ticket id, then exact title, then a clear partial title in the current sprint. Blocks of one task in several sprints are one task; write to its block in the current sprint. It has none there → open one with the same title (character for character), ticket and the status of its newest block.

- **Add task** → new block, not started, at the end of its group; "urgent" or "ASAP" → the top.
- **Reorder** ("move X to the top", "X before Y") → reorder not-started tasks and report the new top three.
- **Start** → status doing, and a line `- <today> Started`.
- **Wait / blocked on someone** → status waiting, `Waiting on: <who or what>`, `Since: <today>`, and a `Blocked: <what it waits on>` line. No matching task → open a waiting block in the user's words.
- **Unblocked** ("infra granted the SA") → status doing and a plain line saying what unblocked it. Leaving waiting for any status other than carried over removes `Waiting on:` and `Since:`.
- **Done** → status done and a `Delivered: <what they said was done, or the title>` line. Unless their words already state a result, ask **once**: "What changed, or how could someone see it?" and add the answer as `→ result → evidence` (no answer → leave the line as is).
  - A step finished inside a task ("finished the null rule for 4821") is only a `Delivered:` line; the task stays open. Unsure which they meant → ask. Nothing matches → open a block with status done and that line.
- **Drop** → status dropped and a `Dropped: <reason>` line (`Dropped:` alone when no reason is given).
- **Note / decision / blocker / idea / meeting** → one entry with the matching prefix, placed by the first rule that fits:
  1. About an existing task → that task (a meeting about it too).
  2. Work that will take more than a day, could get blocked, or is a second line about the same thing as a line in the current sprint's `### Notes` → *promote* it to a task and start it, unless it is for later. Offer in the report to move that earlier line into it; move it only on a yes (lines in past sprints stay put). Not sure it is a task → ask once: "New task, or a note?"
  3. A meeting → `### Meetings`. With decisions or action items it is a MoM: follow `workflows/notes.md`.
  4. Done for or with other people — helping, reviewing, mentoring, pairing, interviewing, improving a team process → `### Collaboration`.
  5. Something learned — read, studied, a new skill or tool, a gotcha → `### Learned`.
  6. Anything else — a link, `Off` for leave (dated on the day off, `Off (half day)` when partial), an `Idea:` not about a task → `### Notes`.
- **Something to do later** ("need to…", "want to try…") → a not-started task; a vague wish is an `Idea:`.
- **Ideas** ("what ideas are open") → list `Idea:` title lines, newest first, each with its date and task title (or Notes). Write nothing.
- **"Where was I" / "what's pending"** → doing tasks, waiting tasks with days since `Since`, the first three not-started tasks, and the latest three dated lines (title line only, skipping `Idea:` and `Started`). Write nothing.

Done when the file reflects the request and the user has the one-line report; for a read, the user has the answer and the file is unchanged.

## 5. Workflows

| When | Open |
|---|---|
| Long notes, diagrams, images, "log what we just did", a meeting with decisions or action items (MoM), on-call, ceremonies, admin, 1:1s | `workflows/notes.md` |
| "How far is 4821", or an update to paste into a ticket | `workflows/ticket-update.md` |
| A new ticket id, a task given only an id, a bare id or `Ticket:` field in a block you change | `workflows/tickets.md` |
| "Standup", "daily", "scrum update" | `workflows/standup.md` |
| A write finds the current sprint's (or month's) heading missing | `workflows/rollover.md` |
| Config missing, log missing, or the user wants to change path, sprint settings, language, tracker or status words | `workflows/setup.md` |
| Fill in days that were not logged, from git, GitHub or Azure DevOps | `workflows/backfill.md` |
