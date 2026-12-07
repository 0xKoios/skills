# Workflow: brag-capture

Goal: turn what the user just described into one or more **Entries** and append them to the brag file. How: read config (`../SKILL.md` §1); shape drafts with `../references/evidence-and-categories.md`.

## Intake

1. Read config. Missing → **brag-setup** (`brag-setup.md`) first.
2. Accept whatever the user typed: one line, bullets, a pasted ticket title, "I finished X today". Split it into separate accomplishments.

## Rewrite

For each accomplishment, rewrite it per **Rewrite a rough note** in the evidence reference. When result or evidence is missing, ask **one** combined question per accomplishment, offering the evidence the user almost always has:

> What changed because of this — and do you have a ticket ID, a date, or who asked for it?

Whatever the answer — including "nothing" — draft the **Entry** and mark remaining gaps `(evidence needed)`. Optional: tag a **category**. Check each draft against **Anti-patterns**.

## Confirm and write

This is the write gate for capture and for **brag-backfill**, which points here. Rules **Confirm before writing**, **Append-only** and **Report** in `../SKILL.md` §2 apply.

1. Show all drafts with gaps labeled and ask whether to save them.
2. On agreement, append under the right heading (`../SKILL.md` §3): the current sprint's `## Sprint N` when **Work log path** is set and that log's newest heading is a sprint; otherwise `## YYYY-MM` for the month the work happened. Create the heading (newest first) or the file if missing.
3. Report.

Done when the user agreed and the entries are in the file — or they declined.
