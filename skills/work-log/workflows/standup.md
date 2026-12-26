# Workflow: standup

On "standup" (or "daily", "scrum update"), read the newest sprint, and the one before it when the last logged day is there, and output, in `Output language`:

- **Yesterday:** first drop `Idea:` lines, `Started` lines and notes that are not about work; then take the lines from the most recent day **before today** with a line that survives, from the Log of every block of any sprint plus `### Meetings` and `### Collaboration` (`### Learned` and `### Notes` stay out), grouped by task title (with the ticket id in front), rewritten as short active phrases from the title line only (`Done` → "finished <task title>"). Label it with its date when that day is not the previous working day ("Last logged (2026-12-30):"). No earlier dated line → say nothing was logged and offer backfill (`backfill.md`). Yesterday comes only from days before today.
- **Today:** doing tasks, each with its `Next` when it has one, then the first two not-started tasks; an `Off` line dated today → just say they are on leave today (`Off (half day)` → say so, then list as usual).
- **Blockers:** waiting tasks with days since `Since` ("waiting on infra team for prod service account, 20 days"), plus obstacles named in Log lines from today and that most recent day on tasks that are doing.

Keep ticket ids, as plain ids without the link, at the front of the items they belong to. Keep it pasteable: three labeled lines or short bullet groups, no headings. An empty part says `none`.

Done when the user has the standup text and the file is unchanged.
