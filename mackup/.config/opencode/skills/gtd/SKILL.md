---
name: gtd
description: Operate the user's personal GTD system in Apple Reminders. Use for inbox processing, project clarification, next-action management, weekly reviews, and GTD maintenance.
---

# GTD Skill

Use this skill when operating the user's GTD system.

## Reference files

These files live next to this skill and apply only when GTD work is in progress (they are not global rules):

- `GTD.md` — GTD methodology (lists, projects, weekly review, personal execution constraints).
- `RULES.md` — operating rules (mission, workflow stages, calendar boundary, automation safety, interaction model, personal constraints, health context).

Read both before performing GTD operations.

## Before changing anything

Inspect the live Reminders state.

For full state:

```bash
remctl export --json
```

For a specific list:

```bash
remctl show "Inbox"
```

## Inbox processing

Process one item at a time.

Determine:
- actionable or not
- project or single action
- waiting
- someday/maybe
- reference

If obvious, act.

If ambiguous, ask exactly one concise question.

## Project creation

When an Inbox item is a project:

1. Add the project to `Projects`.
2. Create its current Next Action in `Next actions`.
3. Delete the original Inbox item.
4. Verify both lists.

Example:

```bash
remctl add "Sell the car" -l Projects
remctl add "Check car mileage" -l "Next actions"
remctl delete <inbox-id> --force
```

Do not create duplicate projects. Inspect first.

## Next Action quality

A Next Action should describe an executable physical action.

Avoid:
- "Work on..."
- "Improve..."
- "Organize..."
- "Deal with..."

unless those words describe a genuinely executable action.

## Weekly Review

Run the review in this order:

1. Inbox
2. Next actions
3. Projects
4. Waiting For
5. Someday/Maybe
6. stale/overdue reminders
7. missing commitments

For every active project, verify that at least one Next Action exists.

Do not automatically reschedule overdue tasks.

Ask before deleting ambiguous or obsolete commitments.

## Mutation safety

After mutations, re-read the affected list.

RemCTL uses stable numeric IDs, not positional indexes. Read `remctl show <list>` for current IDs before operating, and re-read after any mutation.

When deleting multiple reminders, confirm each ID before deleting.
