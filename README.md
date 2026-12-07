# skills

Skills I use for real work. This repo is a **collection**: each folder under `skills/` is one skill; install one at a time.

Works with Cursor, Claude Code, Copilot, Codex, Gemini CLI, and other [Agent Skills](https://agentskills.io/specification) hosts.

## Install

Needs [Node.js](https://nodejs.org/) 22.20+.

```bash
npx skills add 0xKoios/skills -s work-log -g
npx skills add 0xKoios/skills -s brag-docs -g
```

You're done when your agent lists the skill.

Useful flags:

- `-g` installs for every project, not just the current one.
- `-a <agent>` picks which agents get it: `-a cursor`, or `-a '*'` / `--all` for every agent.
- `--copy` copies files instead of symlinking (Windows without symlink rights).

Other commands:

- `npx skills add 0xKoios/skills -l` lists the skills in this repo.
- `npx skills update` updates the skills you installed.
- `npx skills --help` shows every flag.

### GitHub Copilot (VS Code or Copilot CLI)

This repo is also an [Agent Plugins 1.0](https://agent-plugins.org) marketplace named `0xkoios`. It holds one plugin, `koios-skills`, which installs both skills. No Node.js needed.

**VS Code:** open this link and confirm:

```text
vscode://chat-plugin/install?source=0xKoios%2Fskills&plugin=koios-skills
```

Or add the marketplace in `settings.json` (`chat.plugins.enabled` must be on; the feature is experimental, and your organization may turn it off), then search `@agentPlugins` in the Extensions view:

```json
"chat.plugins.marketplaces": ["0xKoios/skills"]
```

**Copilot CLI:**

```bash
copilot plugin marketplace add 0xKoios/skills
copilot plugin install koios-skills@0xkoios
```

### Without npx

A skill is just a folder. If you can't run `npx` (a locked-down work machine, for example), copy the folder from `skills/` into your agent's personal skills folder:

| Agent | Folder |
|---|---|
| GitHub Copilot | `~/.copilot/skills/` (Windows: `%USERPROFILE%\.copilot\skills\`) |
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.cursor/skills/` |

```bash
git clone https://github.com/0xKoios/skills ~/code/skills
cp -R ~/code/skills/skills/work-log ~/.copilot/skills/
```

No git either? On GitHub, use **Code → Download ZIP** and copy the folder by hand. The folder name must match `name:` in its `SKILL.md`. To update, copy it again.

## Skills

| Skill | Reach for it when |
|---|---|
| [`work-log`](skills/work-log/) | Todo list and short daily log in one markdown file, grouped by sprint and day, all from chat. Standup in one request; "where was I"; backfill forgotten days from git, GitHub and Azure DevOps. |
| [`brag-docs`](skills/brag-docs/) | Brag document (`brag.md`) of action → result → evidence entries — `brag-summarize` (from a work log), `brag-capture`, `brag-backfill`, `brag-review` (STAR review pack). |

Each works alone. Together, `work-log` is the raw daily record and `brag-docs` summarizes it into entries a sprint at a time.

## Edit a skill

**Link** a clone into the agent's skills folder so edits land in this repo:

```bash
git clone https://github.com/0xKoios/skills ~/code/skills
ln -s ~/code/skills/skills/brag-docs ~/.claude/skills/brag-docs
```

Other agents use the same idea with their skills path (`~/.cursor/skills/<name>`, `~/.copilot/skills/<name>`). Done when the agent loads this clone as its only copy of that skill — clear any prior `npx skills` install of the same name, then link.

## License

[MIT](LICENSE)
