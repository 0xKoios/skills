# Workflow: ticket status and updates

Find the task per `../SKILL.md` §4 (**Finding a task**). Reply in `Output language`; quoted lines stay as typed.

## Task status

"How far is 4821", "4821 ไปถึงไหนแล้ว" → the task's status and fields from its newest block, then each block's `Result`, `Proof`, `Feedback` and `Next`, then every dated line from all its blocks, oldest first, with details under their line, then the ticket link once. Write nothing.

## Update draft

"Draft a comment for 4821":

1. From all the task's blocks, take the lines dated on or after the newest `Updated:` among them (all lines when there is none), skipping `Started`. None → say there is nothing new since that date, and stop.
2. Write a short update for the team from those lines and their details (describe a diagram in words); its first sentence states where the work stands, from the newest block's `Result` when it has one. Add its `Proof` and `Next`; leave `Feedback` out. It may propose a change to the ticket (scope, acceptance criteria) from an `Idea:` line or a decision.
3. Show it for the user to paste into the ticket. The user posts it: you never post to the tracker or edit the ticket, even if asked; say so and hand over the text.
4. The user says they posted it → set `Updated: <today>` on the task's current block and report it in one line.

Done when the user has the text, and `Updated:` is set only after they said they posted it.
