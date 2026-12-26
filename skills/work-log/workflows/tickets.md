# Workflow: ticket ids in headings

Format: `### [id] <title>`, with one definition `[id]: <url>` per ticket at the end of the file (`../SKILL.md` §2).

- **Id:** "4821", "#4821", "AB#4821", "PROJ-123" → the id as the tracker writes it, without `#` or `AB#`.
- **Url:** `Ticket link` from config with `{id}` replaced.
  - `not set yet` → collect it first (`setup.md`, Tracker — on first need).
  - `none` → the bare id (`### 4821 DQ check sales table`) and no definition.
- **Title by id** ("add 4830"):
  1. `Tracker` or `Ticket link` is `not set yet` → collect them first.
  2. `Tracker` is `Azure DevOps` and `ADO org` / `ADO project` are set → read the title with `az boards work-item show --id <n> --org <ADO org> --query 'fields."System.Title"' -o tsv` (read-only).
  3. Any other tracker, or `az` is missing, not signed in or finds no such item → ask for a short title once.
- **Upgrade on touch:** a bare id in a heading you write becomes `[id]` with its definition once `Ticket link` is set.
- **Older logs:** a field-line `Ticket: [id]` counts as the task's ticket. Any change to that block (a line, status, rename) moves it to the front of the heading; reading leaves it.

Done when the heading carries the ticket and, unless `Ticket link` is `none`, its definition is at the end of the file.
