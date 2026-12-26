# skills

Skills I use for real work. This repo is a **collection**: each folder under `skills/` is one skill; install one at a time.

Works with Cursor, Claude Code, Copilot, Codex, Gemini CLI, and other [Agent Skills](https://agentskills.io/specification) hosts.

## Install

Needs [Node.js](https://nodejs.org/) 22.20+.

```bash
npx skills add 0xKoios/skills -s work-log -g
npx skills add 0xKoios/skills -s brag-doc -g
npx skills add 0xKoios/skills -s scannable-writing -g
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

### [`work-log`](skills/work-log/)

Your tasks and what you did on each, in one markdown file grouped by sprint. You drive it from chat and never open the file, but it reads at a glance when you do.

- **Tasks:** add, start, wait, done, drop, reorder by priority. Each shows its status, result, proof, feedback and history.
- **Tickets (optional):** Azure DevOps, Jira, GitHub Issues or any tracker with a link per id. Draft an update to paste into the ticket.
- **Standup:** yesterday, today and blockers in one request.
- **"Where was I":** what you're on, what's waiting, what's next.
- **Backfill:** fill in forgotten days from git, GitHub and Azure DevOps.

### [`brag-doc`](skills/brag-doc/)

A brag document (`brag.md`) of entries written as action → result → evidence, ready for a performance review.

- **`brag-summarize`:** turn a sprint of your work log into entries.
- **`brag-capture`:** write one accomplishment down now.
- **`brag-backfill`:** recover a past period from memory, git, GitHub and Azure DevOps.
- **`brag-review`:** build a review pack with STAR stories.

Use either one on its own, or both: `work-log` holds what you did each day, and `brag-doc` turns each sprint of it into review-ready entries.

### [`scannable-writing`](skills/scannable-writing/)

Text you take in at a glance: bottom line first, one clause per line, and each mark with one job (`→` result, `Note:` caveat, `1.` steps). Runs only when you call it: `/scannable-writing` reformats your last reply, or the text you pass it.

## Edit a skill

To change a skill and try it right away, point your agent at a clone of this repo instead of an installed copy. Every edit you save is live in the next chat, and it is already in git, ready to commit.

1. **Clone the repo:**

   ```bash
   git clone https://github.com/0xKoios/skills ~/code/skills
   ```

2. **Remove any installed copy** of the skill, so the agent loads only your clone: delete its folder from your agent's skills folder (the one in step 3), or, for the plugin, run `copilot plugin uninstall koios-skills`.

3. **Link the skill into your agent's skills folder:**

   ```bash
   ln -s ~/code/skills/skills/work-log ~/.claude/skills/work-log
   ```

   Swap in your agent's folder: `~/.copilot/skills/`, `~/.cursor/skills/`. On Windows, use a junction (no admin rights needed):

   ```bat
   mklink /J %USERPROFILE%\.copilot\skills\work-log C:\code\skills\skills\work-log
   ```

4. **Check it loaded:** start a new chat and ask the agent which skills it has.

Changed anything under `skills/`? Bump `version` in `plugin.json` and `.github/plugin/marketplace.json` (both places, same value); CI fails without it.

Before you open a pull request, run the same checks as CI:

```bash
bash scripts/validate-repo.sh
uvx --from skills-ref==0.1.1 agentskills validate skills/work-log
```

## License

[MIT](LICENSE)
