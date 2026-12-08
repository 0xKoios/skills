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

## Azure DevOps and backfill sources (collected on first need)

- Repos: not set yet
  (absolute paths to scan, comma-separated: a git repo, or a parent folder whose child and grandchild repos are all scanned; `not set yet` → current repo)
- ADO org: not set yet
  (e.g. `https://dev.azure.com/contoso`; asked with ADO project on the first backfill or the first card; `none` = skipped: cards are written without a link, backfill uses the `az devops configure` default)
- ADO project: not set yet
