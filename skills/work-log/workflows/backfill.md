# Workflow: backfill

Goal: fill in days the user did not log, from the work they left behind in git, GitHub and Azure DevOps. Lines follow the format in `../SKILL.md` §2; numbers only from what the sources say.

## Before reading anything

1. Read config (`../SKILL.md` §1).
2. **Agree the date range** ("last week", "12-08 to 12-12"). Read no source until the range is agreed.

## Sources

Use each in order. A CLI that is missing or not signed in → skip it and say so in one line ("`az` not signed in — skipped Azure DevOps"). `Repos`, `ADO org` and `ADO project` still `not set yet` are collected once, on first need (`setup.md`); for `Repos`, offer the current repo as the default.

1. **Git** — in each path in `Repos` (or the current repo when `not set yet`):
   `git -C <repo> log --author="$(git -C <repo> config user.email)" --since="<start> 00:00" --until="<end> 23:59:59" --no-merges --date=short --name-only --pretty='%ad %h %s'`
2. **GitHub** — across all repos, not just the current one:
   `gh search prs --author @me --created "<start>..<end>"` and `gh search prs --author @me --merged-at "<start>..<end>"`, each with `--json number,title,repository,state,createdAt,closedAt,url --limit 100`; drop duplicates. For each PR in a scanned repo, `gh pr view <n> -R <repo> --json commits` gives its commits for grouping.
3. **Azure DevOps** — use `ADO org` / `ADO project`; when `none`, fall back to the `az devops configure` defaults, and skip Azure DevOps (say so) if those are empty too.
   - Work items: `az boards query --org <ADO org> --project <ADO project> --wiql` with `[System.ChangedDate] >= '<start>'` and **no upper bound** (ChangedDate is the item's *last* change, so work done in the range on items touched since would be lost), and `([System.ChangedBy] EVER @Me OR [System.AssignedTo] EVER @Me)` (plain `[System.ChangedBy] = @Me` matches only the last person to change an item). Then keep only items whose updates show a revision by the user inside the range: `az devops invoke --area wit --resource updates --route-parameters id=<id> --org <ADO org> -o json`.
   - Pull requests: `az repos pr list --creator <user email, from `az account show --query user.name -o tsv`> --status all --org <ADO org> --project <ADO project>` and keep those created or completed in the range.

## Draft

1. **Group** what tells one story into one line: a PR and its commits (from `gh pr view`), commits touching the same files within three days, a work item and the PR that closed it. A group gets one line only, on its date — not extra lines on earlier days.
2. **Skip what is already in the log**: drop a drafted line when its card number, its reference (PR number, commit hash) or its title already appears in the log on any day.
3. **Marker**: merged PR or closed work item → `done |`; anything else → `note |`. Use `decision |` or `blocked |` only when the source text says so.
4. **Date** each line on the day the work landed: the latest of merge date, close date and last commit date in the group.
5. **Text**: the PR or work-item title, plus a short detail from commit messages if it adds something; a work item's card link at the front (`done | [4821](…) …`, per `../SKILL.md` §2), and other references after `→` (`→ PR #15`); a PR that closes a work item takes that card number. Numbers only if the source contains them. Backfilled `done` lines do not trigger the "what changed" question from `../SKILL.md` §4.

## Confirm and write

1. Show the drafted lines grouped by day, each followed by its sources in parentheses, and ask whether to save them. Skipped sources were already announced; do not repeat them here. Apply edits; drop lines the user rejects.
2. Insert each line under its day heading. A missing day or sprint/month heading is created in **date order** (newest first) between its neighbours — never at the top of the log unless it is the newest. Existing lines on that day stay; new lines go below them.
3. Report in one line how many lines went to which days.

Done when the agreed range is written, the user declined, or no source had anything for the range (say so).
