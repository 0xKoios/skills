# Workflow: long notes, diagrams, meetings

Entries follow `../SKILL.md` §2 (**Verbatim**, **Details**) and are placed per §4. What you write here is *composed* text: show it, then save it on a clear yes (§3 **Confirm composed text**).

## Diagrams and images

- Diagrams go in details, drawn in ASCII inside a plain fenced code block, so they read in any editor and keep their alignment in previews. A fenced `mermaid` block only when the user asks for Mermaid.
- Images the user gives you (screenshots, draw.io or Excalidraw exports) go into an `attachments/` folder next to the log as `YYYY-MM-DD-<short-name>.<ext>`, linked in details as `![<short name>](attachments/<file>)`. Images come only from the user.

## "Log what we just did"

One entry per task the session touched: a title line, then details — what was decided (as `Decided:` sub-bullets) first, then what was found, what is still open, and a diagram when it explains better than words.

Done when every task the session touched has its draft entry shown and the user has answered.

## Meeting notes / MoM

"Log this meeting for 4821", then notes, usually recalled from memory:

1. Rewrite them as one `Meeting: <topic> (<people>)` title line with details in this order, keeping only parts the user mentioned: `Decided:` points, `Action items` (who, what, by when), then what was discussed or found. A decision that is also an action item is written once, as the action item.
2. Names, dates and numbers come only from what the user said; relative dates ("this Friday") become full dates you show. Anything unclear → ask once, then leave it out.
3. Place it in the task it is about, else in `### Meetings`.
4. In the same message offer, without writing them yet, each of the user's own action items as a new not-started task, titled with its due date when given (`Add retry with backoff (by YYYY-MM-DD)`) and with no ticket of its own. Other people's action items and the decisions stay in the meeting.

"Keep it as I wrote it" → store their text as details, verbatim, under a title line.

Done when every person, date and number in the draft appears in the user's message, and the user has answered the save question and the task offer.

## Kinds of work

Placed per `../SKILL.md` §4 once the kind is known:

- On-call is one task per rotation, `On-call week of YYYY-MM-DD` (the rotation's first day, else the Monday of this week), doing, with a line per page. The last day of a rotation is that date + 6 unless the user says otherwise; a rotation past its last day is an ended rotation, and an ended rotation still doing gets status done (no line added) at rollover or when the user logs the next on-call line.
- Log routine ceremonies (standups, planning, retros) and admin (expenses, access requests) only when the user asks or something was decided.
- Log a 1:1 only when asked, as its decisions and action items in `### Meetings`.
