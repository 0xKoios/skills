# Workflow: rollover to a new sprint or month

Run before a write when the current sprint's heading is missing (`../SKILL.md` §1). Read-only requests skip it.

**Sprint number and dates** from config: sprint `k` starts at `Sprint 1 start + (k − 1) × length` (k may be ≤ 0 for dates before sprint 1); end = start + length − 1 calendar day. **No sprints configured:** the same at the first write in a new month, with `## YYYY-MM`.

1. Add `## Sprint N — start to end` above the newest sprint. Several sprints skipped → roll straight into the current sprint, with no empty sprints in between.
2. For each block in the newest earlier sprint whose status is not started, doing or waiting:
   - an on-call task whose rotation has ended (`../SKILL.md` §4, **Kinds of work**) → set to done where it is;
   - a not-started block with no dated lines and no block in an earlier sprint → move it whole into the new sprint (keeping not-started order);
   - otherwise *carry it over*: set its status to `<carried over word> → Sprint N`, leave it where it is, and open a block in the new sprint with the same heading (title and ticket), status and the fields `Waiting on:`, `Since:` and `Updated:` when present. Dated lines stay in the old block, and the new block starts empty (no `Started` line).
3. The sections stay in their sprint.
4. Do the user's request, then ask for a one-line goal and add it after the heading when given (skipped → no `Goal:` line). The question never holds up the request.

Done when every not-started, doing or waiting block of the previous sprint either moved whole or is carried over to a block that exists in the new sprint.

**Writing to a past sprint** (backfill) follows `backfill.md`; missing sprint headings are inserted in date order, newest first.
