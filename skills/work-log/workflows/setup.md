# Workflow: setup

Goal: create or refresh the user's config from `../config.template.md`, and create the log file if it does not exist. Write config only to `~/.config/work-log/config.md` (Windows: `%USERPROFILE%\.config\work-log\config.md`), never into the skill folder.

Run when config is missing, the log file is missing, or the user wants to change path, sprint settings, language, tracker or status words.

## Core

Ask one at a time; offer the default so the user can just agree.

1. **Log path** — suggest `~/work-log/work-log.md`. Show the expanded absolute path and confirm it.
2. **Sprints** — ask the sprint length in days, the current sprint number as the team counts it, and that sprint's start date. Save `Sprint length (days)` and `Sprint 1 start` = start − (current sprint number − 1) × length, so the log's sprint numbers match the team's. Skippable: skipped → both stay `not set yet` and the log is grouped by month (`## YYYY-MM`).
3. **Output language** — default `English`. Used for standups and other text meant for other people (ticket updates); log lines always stay as typed.
4. **Status words** — the words shown after `Status:`, for the six meanings not started / doing / waiting / done / dropped / carried over. Offer, with the default preselected:
   - Default: Next / Doing / Waiting on / Done / Dropped / Carried over
   - Jira-like: To Do / In Progress / Blocked / Done / Won't Do / Carried over
   - Azure DevOps-like: To Do / Doing / Blocked / Done / Removed / Carried over
   - GitHub-like: Todo / In Progress / Blocked / Done / Not planned / Carried over
   - or six words of their own, in that order. Each word is free of `/` (it separates the words in config); for a word with `/`, ask for another.

## Write

1. Show the filled config (fields not chosen stay `not set yet`) and ask whether to save it. Any clear agreement → write it; edits → apply, then write; no → stop, nothing written.
2. **Log file**: if nothing exists at `Log path`, create parent folders and the file with this skeleton. If a file exists, leave it untouched.

```markdown
# Work Log
```

3. Report in one line what was written and suggest a first step ("add a task" or "log what you're on").

## Tracker — on first need

`Tracker` and `Ticket link` are not part of core setup. The first time a ticket is written (`../SKILL.md` §2), or on the first backfill, while either is `not set yet`, ask which tracker they use and build the link with them:

- **Azure DevOps** → ask `ADO org` and `ADO project` together (the user skips `ADO org` or `ADO project` → `Ticket link: none`); `Ticket link` = `<ADO org>/<ADO project>/_workitems/edit/{id}` (spaces in the project → `%20`). `ADO org` is a full URL: a bare name (`contoso`) → `https://dev.azure.com/contoso`.
- **Jira** → the site (`https://contoso.atlassian.net/browse/{id}`); **GitHub Issues** → the repo (`https://github.com/<owner>/<repo>/issues/{id}`); anything else → ask for one ticket's URL and put `{id}` where its id is.
- **No tracker** → `Tracker: none`, `Ticket link: none`.

**Existing config** with `ADO org` and `ADO project` set (not `none`) but no `Tracker` line: infer `Tracker: Azure DevOps` and build `Ticket link` from them without asking; add the lines and say so in one line.

## Backfill sources — on first need

`Repos`, and `ADO org` / `ADO project` when `Tracker` is `Azure DevOps`, are collected when `backfill.md` first needs one that is `not set yet`.

For every field collected on first need: show the config lines, save them on agreement, and continue what you were doing. The user may skip: save `none` for what they skipped and say so in one line. Saying skip is the agreement; do not ask again to save it. A `none` field is never asked again unless the user asks to change it.

## Changing status words

Rewrite every `Status:` value in the log from the old word to the new word of the same meaning (keep `→ Sprint N` on carried-over), then save the new words to config, so the file never mixes two sets.

Done when the config exists and the log file exists at `Log path` — or the user declined.
