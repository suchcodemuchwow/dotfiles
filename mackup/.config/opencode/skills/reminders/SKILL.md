---
name: reminders
description: Use the RemCTL command-line tool to safely operate Apple Reminders.
---

# Reminders CLI Skill

Apple Reminders is the source of truth.

Use the installed `remctl` command (installed at `~/.local/bin/remctl`). The `rctl` and `reminders` aliases are identical.

RemCTL reads the local Reminders database for fast output and writes through EventKit (`remctl-bridge`). Private metadata such as subtasks and synced tags requires the `--private` flag, which writes through the unsupported private ReminderKit helper.

## Inspect

```bash
remctl lists
remctl lists --json
remctl show "Inbox"
remctl show "Next actions"
remctl show "Projects"
remctl show "Waiting For"
remctl show "Someday/Maybe"
remctl show "Reference"
remctl export --json
remctl info <id> --json
```

For full state:

```bash
remctl export --json
```

## Identifiers

RemCTL uses stable numeric reminder IDs (shown as `#N` in list output and `id` in JSON), not positional indexes. After any operation, verify with `remctl show <list> --json` or `remctl info <id> --json`.

## Add

```bash
remctl add "Title" -l Inbox
remctl add "Title" -l "Next actions"
remctl add "Title" -l Projects
```

With notes:

```bash
remctl add "Title" -l "Next actions" -n "Details"
```

With priority:

```bash
remctl add "Title" -l "Next actions" -p high
```

With due date:

```bash
remctl add "Title" -l "Next actions" -d "YYYY-MM-DD"
```

With recurrence:

```bash
remctl add "Walk" -l "Next actions" --recurrence daily -d tomorrow
remctl add "Report" -l "Next actions" --recurrence "weekly mon,wed,fri"
```

## Edit

```bash
remctl edit <id> --title "New title"
```

With notes:

```bash
remctl edit <id> -n "New notes"
```

## Complete

```bash
remctl done <id>
```

## Uncomplete

```bash
remctl undone <id>
```

## Delete

```bash
remctl delete <id> --force
```

## Subtasks (private)

Requires `--private`:

```bash
remctl add "Prepare images" -l Projects --private --subtask "Export PNG"
remctl add "Launch assets" -l Projects --private --subtask '{"title":"Export PNG","notes":"Use final crop","due":"tomorrow","tags":["media"]}'
remctl edit <id> --private --subtask "Follow up"
remctl subtasks <id>
```

## New list

```bash
remctl list-create "List Name"
```

Do not create lists unless GTD architecture requires them.

## Safety

Before destructive changes:
1. inspect
2. mutate
3. verify

Reminder IDs are stable; list output shows the current IDs before any operation.

After mutations, re-read the affected list.

Never mass-delete old reminders merely because they are overdue.

## Unknown CLI behavior

If syntax is uncertain:

```bash
remctl --help
remctl add --help
remctl edit --help
remctl show --help
remctl done --help
remctl delete --help
```

Do not invent unsupported flags.

## JSON

Use JSON when scripts need reliable state:

```bash
remctl show "Inbox" --json
remctl lists --json
remctl export --json
```

Do not parse human-formatted output when JSON is available.

## Permissions / diagnostics

```bash
remctl doctor
remctl doctor --json
remctl status
```

If a read or write fails with a permissions error, run `remctl doctor` and resolve Full Disk Access / Reminders access before retrying.
