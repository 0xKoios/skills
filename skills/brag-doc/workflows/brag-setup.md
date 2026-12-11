# Workflow: brag-setup

Goal: create or refresh user config from `../config.template.md`. Write only to the config path in `../SKILL.md` §1 — never into the skill folder.

Run when config is missing, the user asks to set up their brag doc, or the path or language changed.

## Core

1. **Work log** — if `~/.config/work-log/config.md` exists and has a `Log path`, copy it into **Work log path** and say so. Otherwise leave **Work log path** `not set yet`.
2. **Brag path** — suggest a file named brag.md in the same folder as the work log when there is one, else `~/brag-doc/brag.md`. Show the expanded absolute path and confirm it.
3. **Output language** — default `English`.
4. **Write** — show the filled config and ask whether to save it. Any clear agreement → write it; edits → apply, then write; no → stop, nothing written.

Done when the config file exists and the user has a next step — or they declined. Suggest **brag-capture** for a first entry, or summarizing the latest sprint when a work log exists.

## On first need

When a later workflow hits `not set yet` for **Brag path** or **Work log path**: ask for the value (the user may skip), show the config line, save it on agreement, and continue. Skipped **Brag path** → show the drafted entries as pasteable markdown and stop; do not invent a path.
