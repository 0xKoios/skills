# Workflow: backfill

Goal: fill in days the user did not log, from the work they left behind in git, GitHub and Azure DevOps. Lines follow the format in `../SKILL.md` §2; numbers only from what the sources say.

## Before reading anything

1. Read config (`../SKILL.md` §1).
2. **Agree the date range** ("last week", "12-08 to 12-12"). Read no source until the range is agreed.

## Sources

`Tracker` is `not set yet` → collect it first (`setup.md`, Tracker — on first need). Use each in order. A CLI that is missing or not signed in → skip it and say so in one line ("`az` not signed in — skipped Azure DevOps"). `Repos` (and `ADO org` / `ADO project` when `Tracker` is `Azure DevOps`) still `not set yet` are collected once, on first need (`setup.md`); for `Repos`, offer the current repo as the default and say a parent folder (`~/work`) covers every repo inside it.

1. **Git** — each path in `Repos` (or the current repo when `not set yet`) is a repo or a parent folder. A path with a `.git` entry (folder or file) is a repo. Any other path is a parent folder: its repos are the folders with a `.git` entry that are a child or grandchild of it (`~/work/etl` or `~/work/team/etl`), found again every run so new clones are picked up. A child that is a repo is not searched for more repos. A repo nested deeper is not scanned; to include it, add its own path to `Repos`. Say in one line what was covered ("Scanned 7 repos under ~/work"); repos with no commits in the range need no mention. In each repo:
   `git -C <repo> log --author="$(git -C <repo> config user.email)" --since="<start> 00:00" --until="<end> 23:59:59" --no-merges --date=short --name-only --pretty='%ad %h %s'`
2. **GitHub** — across all repos, not just the current one:
   `gh search prs --author @me --created "<start>..<end>"` and `gh search prs --author @me --merged-at "<start>..<end>"`, each with `--json number,title,repository,state,createdAt,closedAt,url --limit 100`; drop duplicates. For each PR in a scanned repo, `gh pr view <n> -R <repo> --json commits` gives its commits for grouping.
3. **Azure DevOps** — only when `Tracker` is `Azure DevOps`; otherwise skip it without mention. Use `ADO org` / `ADO project`; when `none`, fall back to the `az devops configure` defaults, and skip Azure DevOps (say so) if those are empty too.
   - Work items: `az boards query --org <ADO org> --project <ADO project> --wiql` with `[System.ChangedDate] >= '<start>'` and **no upper bound** (ChangedDate is the item's *last* change, so work done in the range on items touched since would be lost), and `([System.ChangedBy] EVER @Me OR [System.AssignedTo] EVER @Me)` (plain `[System.ChangedBy] = @Me` matches only the last person to change an item). Then keep only items whose updates show a revision by the user inside the range: `az devops invoke --area wit --resource updates --route-parameters id=<id> --org <ADO org> -o json`.
   - Pull requests: `az repos pr list --creator <user email, from `az account show --query user.name -o tsv`> --status all --org <ADO org> --project <ADO project>` and keep those created or completed in the range.

## Draft

1. **Group** what tells one story into one line: a PR and its commits (from `gh pr view`), commits touching the same files within three days, a work item and the PR that closed it. A group gets one line only, on its date — not extra lines on earlier days.
2. **Match to a task**: a group with no work item of its own whose title clearly names the same work as a task in the log (any sprint) — the same table, package, job or component, not just shared words — belongs to that task, shown as `(task: <title>?)` among its sources so the user can confirm or drop it. When not sure, leave it unmatched. A work item matches the task with its ticket id.
3. **Skip what is already in the log**: drop a drafted line when its PR number or commit hash already appears in the log, when its title already appears on a dated line, or when it is a work item's own line and that task already has a line with the same prefix (no prefix counts as a note). A task alone is not a duplicate: one task spans many days.
4. **Prefix**: merged PR or closed work item → `Delivered:`; anything else → no prefix (a note). Use `Decided:` or `Blocked:` only when the source text says so.
5. **Date** each line on the day the work landed: the latest of merge date, close date and last commit date in the group. Write it in full: `- YYYY-MM-DD …`.
6. **Text**: the PR or work-item title, plus a short detail from commit messages if it adds something; references after `→`: `→ PR #15`, or `→ commit 98358fc` (short hash) for commits that are not part of a PR. Commits that are part of a PR get the PR reference only. Numbers only if the source contains them. Backfilled `Delivered:` lines do not trigger the "what changed" question from `../SKILL.md` §4.
7. **Placement**: each line goes into its task's block in the sprint that contains its date (or month, per `../SKILL.md` §2); unmatched lines: a merged PR or closed work item becomes its own task block titled from it (status done), anything else goes to that sprint's `### Notes`. A missing block is created with the task's title and ticket (a work item's own title when the task is new) and a status:
   - `Done` when the sources show the task merged or closed inside that sprint;
   - otherwise `Carried over → Sprint N` (or `→ YYYY-MM`), where N is the next sprint that already has a block of this task (including blocks created in this same backfill — place the newest sprint's lines first), or else the current sprint — then also open a block for it in the current sprint (status doing, no lines) if none exists. Sprints in between get no empty blocks.
   Use the configured status words for these.

## Confirm and write

1. Show the drafted lines grouped by sprint and task (sections last), each with its date and followed by its sources in parentheses, and ask whether to save them. Skipped sources were already announced; do not repeat them here. Apply edits; drop lines the user rejects.
2. Insert each line into its block in date order among the existing lines; a line whose date already has an entry in that block joins that day group (`../SKILL.md` §2, **Day group**). A missing sprint/month heading is created in **date order** (newest first) between its neighbours — never at the top of the log unless it is the newest. A new block goes in its status group (`../SKILL.md` §2); a new ticket gets its link definition.
3. Report in one line how many lines went to which sprints and tasks.

Writing is a write like any other: if the current sprint's heading is missing, run rollover (`rollover.md`) as part of it.

Done when the agreed range is written, the user declined, or no source had anything for the range (say so).
