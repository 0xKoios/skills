# Workflow: standup

On "standup" (or "daily", "scrum update"), read the log and output, in `Output language`:

- **Yesterday:** first drop `Idea:` lines, `Started` lines and notes that are not about work; then take the lines from the most recent day **before today** with a line that survives, from every block of any sprint plus `### Meetings` and `### Collaboration` (`### Learned` and `### Notes` stay out), grouped by task title (with the ticket id in front), rewritten as short active phrases from the title line only. Label it with its date when that day is not the previous working day ("Last logged (2026-12-30):"). No earlier dated line → say nothing was logged and offer backfill (`backfill.md`). Yesterday comes only from days before today.
- **Today:** doing tasks, then the first two not-started tasks; an `Off` line dated today → just say they are on leave today (`Off (half day)` → say so, then list as usual).
- **Blockers:** waiting tasks with days since `Since` ("waiting on infra team for prod service account, 20 days"), plus `Blocked:` lines from today and that most recent day on tasks that are not waiting.

Keep ticket ids, as plain ids without the link, at the front of the items they belong to. Keep it pasteable: three labeled lines or short bullet groups, no headings. An empty part says `none`.

Done when the user has the standup text and the file is unchanged.
