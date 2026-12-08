# Workflow: setup

Goal: create or refresh the user's config from `../config.template.md`, and create the log file if it does not exist. Write config only to `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`), never into the skill folder.

Run when config is missing, the log file is missing, or the user wants to change path, sprint settings or language.

## Core

Ask one at a time; offer the default so the user can just agree.

1. **Log path** — suggest `~/work-log/work-log.md`. Show the expanded absolute path and confirm it.
2. **Sprints** — ask the sprint length in days, the current sprint number as the team counts it, and that sprint's start date. Save `Sprint length (days)` and `Sprint 1 start` = start − (current sprint number − 1) × length, so the log's sprint numbers match the team's. Skippable: skipped → both stay `not set yet` and the log is grouped by month (`## YYYY-MM`).
3. **Output language** — default `English`. Used for standups; log lines always stay as typed.

## Write

1. Show the filled config (fields not chosen stay `not set yet`) and ask whether to save it. Any clear agreement → write it; edits → apply, then write; no → stop, nothing written.
2. **Log file**: if nothing exists at `Log path`, create parent folders and the file with this skeleton. If a file exists, leave it untouched.

```markdown
# Work Log

## Todo
### Doing
### Next
### Waiting

---
```

3. Report in one line what was written and suggest a first step ("add a todo" or "log what you're on").

## Backfill sources — on first need

`Repos`, `ADO org` and `ADO project` are not part of core setup. When `backfill.md` first needs one that is `not set yet`, or `ADO org` / `ADO project` the first time a card is written (`../SKILL.md` §2): ask for it — `ADO org` and `ADO project` together — show the config lines, save them on agreement, and continue what you were doing. `ADO org` is a full URL: a bare name (`contoso`) → `https://dev.azure.com/contoso`. The user may skip: save `none` for what they skipped and say so in one line. Saying skip is the agreement; do not ask again to save it. A `none` field is never asked again unless the user asks to change it.

Done when the config exists and the log file exists at `Log path` — or the user declined.
