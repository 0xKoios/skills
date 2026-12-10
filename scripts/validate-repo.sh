#!/usr/bin/env bash
# Repo check: skill frontmatter, file references, one SKILL.md per folder, plugin manifests.
# Usage: scripts/validate-repo.sh   (run from anywhere; exits 1 on any error)
set -u
cd "$(dirname "$0")/.."
errors=0
fail() { echo "ERROR: $*"; errors=$((errors + 1)); }

for skill_md in skills/*/SKILL.md; do
  dir=$(dirname "$skill_md")
  dir_name=$(basename "$dir")

  # Frontmatter: first line ---, then name and description before the closing ---
  [ "$(head -n 1 "$skill_md")" = "---" ] || fail "$skill_md: must start with --- frontmatter"
  front=$(awk 'NR==1{next} /^---$/{exit} {print}' "$skill_md")
  name=$(printf '%s\n' "$front" | sed -n 's/^name:[[:space:]]*//p')
  desc=$(printf '%s\n' "$front" | sed -n 's/^description:[[:space:]]*//p')
  [ "$name" = "$dir_name" ] || fail "$skill_md: name '$name' must match folder '$dir_name'"
  printf '%s' "$name" | grep -Eq '^[a-z0-9-]{1,64}$' || fail "$skill_md: name must be lowercase letters, digits, hyphens (max 64)"
  [ -n "$desc" ] || fail "$skill_md: description is missing"
  [ "${#desc}" -le 1024 ] || fail "$skill_md: description is ${#desc} chars (max 1024)"

  # Every `something.md` in backticks must exist, relative to the file that mentions it
  while read -r file; do
    while read -r ref; do
      [ -f "$(dirname "$file")/$ref" ] || fail "$file: references missing file $ref"
    done < <(grep -oE '`[A-Za-z0-9_./-]+\.md`' "$file" | tr -d '`' | sort -u)
  done < <(find "$dir" -name '*.md')
done

# Every folder in skills/ must be a skill (exact name SKILL.md)
for dir in skills/*/; do
  # ls + exact match, because [ -f ] ignores case on macOS
  ls "$dir" | grep -qx 'SKILL.md' || fail "${dir}: missing SKILL.md (exact name, uppercase)"
done

# Plugin manifests (Agent Plugins 1.0): valid JSON, names consistent, marketplace points at the repo root
python3 - <<'PY' || errors=$((errors + 1))
import json, sys
try:
    plugin = json.load(open("plugin.json"))
    market = json.load(open(".github/plugin/marketplace.json"))
except (OSError, ValueError) as e:
    sys.exit(f"ERROR: plugin manifests: {e}")
bad = []
if plugin.get("$schema") != "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json":
    bad.append("plugin.json: $schema must be the Agent Plugins 1.0.0 URL")
allowed = {"$schema", "name", "version", "description", "author", "homepage", "repository", "license", "keywords", "extensions"}
bad += [f"plugin.json: field '{k}' is not in Agent Plugins 1.0" for k in plugin if k not in allowed]
entries = [p for p in market.get("plugins", []) if p.get("name") == plugin.get("name")]
if len(entries) != 1:
    bad.append(f"marketplace.json: needs exactly one entry named '{plugin.get('name')}'")
elif entries[0].get("source", "").rstrip("/") not in (".", "./", ""):
    bad.append("marketplace.json: source must be the repo root ('./')")
versions = {"plugin.json version": plugin.get("version"),
            "marketplace.json metadata.version": market.get("metadata", {}).get("version")}
if len(entries) == 1:
    versions["marketplace.json plugins[].version"] = entries[0].get("version")
if len(set(versions.values())) != 1:
    bad.append("version fields must match: " + ", ".join(f"{k}={v}" for k, v in versions.items()))
for b in bad:
    print("ERROR:", b)
sys.exit(1 if bad else 0)
PY

# A change under skills/ needs a version bump, compared with the base branch
base="${VERSION_BASE:-origin/main}"
if git rev-parse --verify -q "$base^{commit}" >/dev/null; then
  fork=$(git merge-base "$base" HEAD)
  if [ -n "$(git diff --name-only "$fork" -- skills/)" ]; then
    old=$(git show "$fork:plugin.json" 2>/dev/null | sed -n 's/.*"version": *"\([^"]*\)".*/\1/p')
    new=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' plugin.json)
    [ "$old" != "$new" ] || fail "skills/ changed since $base: bump version in plugin.json and .github/plugin/marketplace.json (now $new)"
  fi
else
  echo "NOTE: skip version-bump check ($base not found)"
fi

if [ "$errors" -gt 0 ]; then
  echo "$errors error(s)"
  exit 1
fi
echo "OK: all repo checks passed"
