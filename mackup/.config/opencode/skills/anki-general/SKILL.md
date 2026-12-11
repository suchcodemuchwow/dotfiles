---
name: anki-general
description: Use when creating, critiquing, or improving non-programming Anki flashcards or decks, including cards derived from books, articles, and other study material. For software engineering or programming flashcards, use anki-engineering instead.
---

# General Anki flashcards

Before drafting or revising cards, read `~/.config/opencode/rules/flashcard-general.md` and follow its applicable content, formatting, and approval workflow. This is the shared source of truth used by Claude Code; do not copy it. If it is unavailable, tell the user and proceed with reasonable flashcard practices.

For Anki operations, inspect the available MCP tools and actual note types and fields. Check existing decks and likely duplicates before adding cards, and verify results. Use the supported Anki interface rather than editing the collection database directly.

## Reading Inbox exception

When asked to create cards from the `Reading Inbox` deck, the request authorizes creating derived cards without an additional approval step, notwithstanding the general rule file's approval requirement. Inspect source notes and place generated cards in existing subject-appropriate decks, not Reading Inbox; avoid creating a deck when a suitable one exists. Keep source notes and ask separately before deleting any of them. Report the resulting destinations and verify additions.
