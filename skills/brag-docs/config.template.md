# brag-docs config

Template only. Setup (`workflows/brag-setup.md`) copies this to the config path in `SKILL.md` §1 and fills it in. Leave this file blank of secrets — it ships in a public repo.

The agent has no memory between chats; this file is how it remembers where to write. Values marked `not set yet` are collected the first time a workflow needs them.

- Brag path: not set yet
  (absolute path to the brag file, e.g. `~/work-log/brag.md`)
- Work log path: not set yet
  (optional; the work log to summarize from, copied from `~/.config/work-log/config.md` when that exists)
- Output language: English
  (language for entries and review packs)
