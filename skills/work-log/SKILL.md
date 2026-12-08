---
name: work-log
description: >-
  Personal work log and todo list kept in one markdown file, grouped by sprint
  and day. Use when the user adds, starts, finishes, drops or waits on a todo;
  says they finished or are blocked on something; wants to log a note, a
  decision or what they just did in this chat; asks for a standup; asks "where was I" or what is pending;
  asks how far a card has got or wants a comment drafted for a card; or
  wants to fill in days they forgot to log from git, GitHub or Azure DevOps.
license: MIT
---

# Work log

Keep one person's **todo list** and **daily log** in a single markdown file, driven entirely from chat. The user should never need to open the file.

## 1. Before anything else

1. **Read config** — `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`). Missing → run `workflows/setup.md` first; never guess the log path.
2. **Read the log** at `Log path`. File missing → `workflows/setup.md` creates it.
3. **Today** is the local date of the machine you run on.

Done when config and the current log are in hand.

## 2. File format

```markdown
# Work Log

## Todo
### Doing
- [4821](https://dev.azure.com/contoso/Migration/_workitems/edit/4821) DQ check sales table (since 12-22)
### Next
- [4830](https://dev.azure.com/contoso/Migration/_workitems/edit/4830) Migrate inventory package
- Write design note for retry policy
### Waiting
- Prod service account from infra team (since 12-18)

---

## Sprint 4 — 2026-12-22 to 2027-01-04
Goal: DQ checks + start inventory

### 2026-12-23
- done | [4821](https://dev.azure.com/contoso/Migration/_workitems/edit/4821) Row-count check vs SSIS → matches 3/3 tables → PR #18
- note | [4821](https://dev.azure.com/contoso/Migration/_workitems/edit/4821) customer_id has ~0.2% nulls, need to ask source owner

### 2026-12-22
- note | started DQ check for sales
```

- **Fixed headings, always in English:** `# Work Log`, `## Todo`, `### Doing`, `### Next`, `### Waiting`, `---`, `## Sprint N — YYYY-MM-DD to YYYY-MM-DD`, `Goal: <text>`, `### YYYY-MM-DD`. You find your place by these; never rename or translate them.
- **No sprints configured** (`Sprint length (days)` or `Sprint 1 start` is `not set yet`): use `## YYYY-MM` instead of `## Sprint N — …`, with no `Goal:` line.
- **Order:** newest sprint (or month) first; newest day first inside it. A day with nothing logged gets no heading.
- **Todo items** are plain bullets, no checkboxes. Items in `### Doing` and `### Waiting` end with `(since MM-DD)`; Waiting items also say who or what they wait on.
- **Log lines** start with one marker: `done |`, `blocked |`, `decision |` or `note |`. Choose it from what the user typed; they never type markers. A `done` line may carry `→ result → evidence` when known.
- **Card number** (optional): an Azure DevOps work-item number right after the bullet in Todo, or right after the marker in a log line, written as a markdown link whose link text is the card number: `[4821](<ADO org>/<ADO project>/_workitems/edit/<n>)`, built from config (spaces in the project name become `%20`). A number counts as a card number only at the start of the text; numbers elsewhere (`3/3`, `PR #18`) are content. "card 4821", "#4821" or "AB#4821" from the user → write the link. Items without a card are fine.
- **No org or project:** the first time a card is written while `ADO org` or `ADO project` is `not set yet`, collect them per `workflows/setup.md` (Backfill sources — on first need). Either is `none` (the user skipped) → write a bare `4821`; it still counts as the card number and matches the linked form.
- **Upgrade on touch:** a bare card number on an item or line you write (start, done, wait, unblock, a new log line) becomes the link once `ADO org` and `ADO project` are set. Other past lines stay as they are.
- **Content stays as typed**, in whatever language the user wrote. Do not translate it.

## 3. Rules

| Rule | Criterion |
|---|---|
| **Write directly** | Todo changes and lines the user dictated are written at once, then reported in one line ("Moved *DQ check* to Doing."). No confirmation. |
| **Confirm rewrites** | Text you composed yourself (a summary of the session, backfilled lines) is shown first and you ask in plain words whether to save it. Any clear agreement counts; apply their edits, then write. |
| **No invented numbers** | Numbers come from the user or from a source you read (commit, PR, work item). Otherwise leave them out. |
| **Log is append-only** | Add lines; change or delete past lines only when the user asks. Todo is edited freely. |
| **Repair in place** | A fixed heading is missing (the file was hand-edited) → recreate it in its fixed position (Todo sections in the order Doing, Next, Waiting; `---` before the first sprint/month). Never append at the end of the file instead. |
| **Ambiguous target** | A request matches more than one todo item ("done DQ" with two DQ items) → ask which one and change nothing until answered. Exception: "done" or "wait" with exactly one match in `### Doing` takes that one. |

## 4. Daily operations

Only operations that add a **log line** write under today's heading inside the current sprint (or month), creating either if missing (§6). Add, start, unblock and drop change Todo only. New items and moved items go at the end of their section. Keep the spacing of the example in §2.

- **Add todo** → bullet at the end of `### Next` (or Doing / Waiting if the user says so). Given only a card number ("add 4830"): `ADO org` or `ADO project` is `not set yet` → collect them first (§2); either is `none` → skip `az` and ask for a short name; otherwise read its title with `az boards work-item show --id <n> --org <ADO org> --query 'fields."System.Title"' -o tsv` (read-only); `az` missing, not signed in or no such item → ask for a short name once.
- **Matching by number:** "start 4821", "done 4821" match the item with that card number.
- **Start** → move the item to `### Doing`, add `(since MM-DD)`.
- **Wait / blocked on someone** → move the item to `### Waiting` with what it waits on and `(since MM-DD)`; no matching item → add a new Waiting item in the user's words. Also log `blocked | <what it waits on>`.
- **Unblocked** → move it back to `### Doing` with a new `(since MM-DD)`.
- **Done** → remove the item from Todo, log `done | <item>`; no matching todo → just log `done | <what they said>`. Then ask **once**: "What changed, or how could someone see it?" Add the answer as `→ result → evidence`; no answer → leave the line as is.
- **Drop** → remove the item; log nothing unless the user gives a reason (then `decision |`).
- **Note / decision / blocker** the user states → one line with the matching marker.
- **"Log what we just did"** → condense the current chat session into one to three lines (what was done, what was decided, what is still open), then **Confirm rewrites**.
- **Card status** ("how far is 4821", "4821 ไปถึงไหนแล้ว") → where the card sits in Todo (or that it is not there), then every log line with that card number, oldest first with its date and the card shown as a plain number, then the card link once. Reply in `Output language`; quoted log lines stay as typed. Write nothing.
- **Card comment** ("draft a comment for 4821") → write a short comment for the team from that card's log lines, in `Output language`, and show it for the user to paste into the card. You never post to the board yourself, even if asked: say so and hand over the text. Write nothing to the log unless the user asks.
- **"Where was I" / "what's pending"** → read back `### Doing`, `### Waiting` (with days waited), the first items of `### Next`, and the most recent logged day. Write nothing.

Done when the file reflects the request and the user has the one-line report.

## 5. Standup

On "standup" (or "daily", "scrum update"), write nothing and output, in `Output language`:

- **Yesterday:** lines from the most recent logged day **before today**, rewritten as short phrases. Skip `note` lines that are not about work. No earlier logged day → say nothing was logged and offer backfill (`workflows/backfill.md`). Never fill it from today.
- **Today:** items in `### Doing`, then the first two items of `### Next`.
- **Blockers:** `### Waiting` items with days waited ("waiting on infra for prod SA, 5 days"), plus `blocked |` lines from today and that most recent day that are not already listed as a Waiting item.

Keep card numbers, as plain numbers without the link, at the front of the items they belong to. Keep it pasteable: three labeled lines or short bullet groups, no headings. An empty part says `none`.

Done when the user has the standup text and the file is unchanged.

## 6. Sprints and months

- **Sprint number and dates** from config: sprint `k` starts at `Sprint 1 start + (k − 1) × length` (k may be ≤ 0 for dates before sprint 1); end = start + length − 1 calendar day.
- **New sprint:** on the first log line written on or after a sprint's start date, add `## Sprint N — start to end` above the previous sprint, then ask for a one-line goal — only for the current sprint, never for a past sprint created by backfill. Skipped → no `Goal:` line.
- **No sprints configured:** use `## YYYY-MM` for the month of the day being written.
- **Writing to a past day** (backfill): insert its sprint/month and day headings in date order, newest first, not at the top.

## 7. Workflows

| When | Open |
|---|---|
| Config missing, log missing, or the user wants to change path, sprint settings or language | `workflows/setup.md` |
| Fill in days that were not logged, from git, GitHub or Azure DevOps | `workflows/backfill.md` |
