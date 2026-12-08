# Workflow: brag-backfill

Goal: reconstruct **Entries** for a past period, then save them through **brag-capture**'s write gate. How: read config (`../SKILL.md` §1); draft with `../references/evidence-and-categories.md`. A work log already covering the period → use **brag-summarize** instead.

## Before work

1. Read config. Missing → **brag-setup** first.
2. **Period** — agree it explicitly ("last week", "March 2026", "Q3"). Read no source and ask no interview question until it is agreed.

## Sources (optional)

Offer to look these up first; the user may decline. A CLI that is missing or not signed in → skip it and say so in one line.

- **Git:** `git -C <repo> log --author="$(git -C <repo> config user.email)" --since="<start> 00:00" --until="<end> 23:59:59" --no-merges --date=short --pretty='%ad %h %s'` in repos the user names (default: current repo).
- **GitHub:** `gh search prs --author @me --merged-at "<start>..<end>" --json number,title,repository,state,closedAt,url --limit 100`.
- **Azure DevOps:** `az repos pr list --creator <user email> --status completed --org <org> --project <project>` (email from `az account show --query user.name -o tsv`) and `az boards query --org <org> --project <project> --wiql` for work items with `[System.AssignedTo] EVER @Me` closed in the period; org/project from the `az devops configure` defaults or as the user gives them.

Show what was found as prompts for the interview, not as finished entries.

## Interview

Walk the period in chunks the user can recall (week by week for a month, month by month for a quarter or longer). For each chunk:

- What shipped?
- What broke that you fixed?
- Who did you unblock, review for, or mentor?
- What did you build or document that others use?

The user may paste old notes, chat snippets or ticket titles. Stop a chunk when the user has nothing more. Prefer an honest gap over fluff — zero **Entries** for the period is a valid end (say so).

## Draft and write

1. Merge related answers and source items into one accomplishment where they tell one story.
2. Rewrite each per **Rewrite a rough note** — evidence asked once, gaps marked.
3. Assign a primary **category** when helpful.
4. Follow **Confirm and write** in `brag-capture.md`, with each entry under the heading for the day its work landed (**Heading for a date**, `../SKILL.md` §3).

Done when that gate completes for the agreed period (including declined or zero entries).
