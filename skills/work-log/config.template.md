# work-log config

Template only. Setup (`workflows/setup.md`) copies this to `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`) and fills it in. Leave this file blank of secrets — it ships in a public repo.

The agent has no memory between chats; this file is how it finds the log. Values marked `not set yet` are collected the first time something needs them.

## Core (setup)

- Log path: not set yet
  (absolute path to the log file, e.g. `~/work-log/work-log.md`)
- Sprint length (days): not set yet
  (e.g. `14`; leave `not set yet` to group the log by month instead of sprint)
- Sprint 1 start: not set yet
  (`YYYY-MM-DD`, the start of sprint 1 as the team counts it — setup works it out from the current sprint's number and start; needed only with a sprint length)
- Output language: English
  (language for standups and other text meant for other people; log lines stay as typed)
- Status words: Next / Doing / Waiting on / Done / Dropped / Carried over
  (six words, in this order: not started / doing / waiting / done / dropped / carried over; chosen in setup from a preset or typed by the user)

## Tracker and backfill sources (collected on first need)

- Tracker: not set yet
  (`Azure DevOps`, `Jira`, `GitHub Issues`, another name, or `none`; asked with Ticket link the first time a ticket is written)
- Ticket link: not set yet
  (a URL with `{id}` where the ticket id goes, e.g. `https://dev.azure.com/contoso/Migration/_workitems/edit/{id}`, `https://contoso.atlassian.net/browse/{id}`, `https://github.com/contoso/etl/issues/{id}`; `none` = tickets are written as bare ids)
- Repos: not set yet
  (absolute paths to scan, comma-separated: a git repo, or a parent folder whose child and grandchild repos are all scanned; `not set yet` → current repo)
- ADO org: not set yet
  (only when Tracker is `Azure DevOps`, for title lookup and backfill; e.g. `https://dev.azure.com/contoso`; `none` = skipped: backfill uses the `az devops configure` default)
- ADO project: not set yet
