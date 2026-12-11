---
name: anki-engineering
description: Use when creating, critiquing, or improving Anki flashcards and decks for programming or software engineering, including fundamentals, system design, frontend, Git, AWS, React, and Java; not for ordinary coding questions without a flashcard task.
---

# Anki for Software Engineering

Turn studied material and real engineering experience into useful, accurate retrieval practice. Optimize for knowledge the user can apply while coding, debugging, and designing systems, rather than the number of cards generated.

## User's shared flashcard rules

Before creating or revising technical flashcards, read `~/.config/opencode/rules/flashcard-coding.md`. For data structures and algorithms problems or cards, also read `~/.config/opencode/rules/flashcards-dsa.md`. These files are shared with Claude Code, so use the current versions rather than copies.

Follow their applicable formatting and workflow requirements. When those requirements conflict with this skill's general draft format, use the rule file's full-JSON draft and approval workflow. The Reading Inbox exception in section 5 takes precedence over a rule file's general approval requirement. If the files are unavailable, explain this and use this skill's guidance.

## Workflow

### 1. Establish the learning context

- Use the conversation to identify the goal, current knowledge, source, scope, and relevant version or environment.
- Ask only for missing context that materially changes the cards. Otherwise state reasonable assumptions and proceed.
- Distinguish practical implementation, interview preparation, and exam-specific memorization when relevant.
- If the user has not understood the material, explain the difficult concepts or offer a small practice exercise before encoding them into cards.
- For a fixed bug, identify the reusable misconception rather than memorizing the particular variable names or file layout.

### 2. Select learning targets

- Prioritize mechanisms, invariants, common mistakes, failure modes, important distinctions, and decisions with meaningful constraints.
- Include commands and syntax when fluent recall is useful. Skip incidental history, exhaustive API inventories, and volatile trivia unless requested.
- Start with roughly 10–20 cards per batch; use fewer if appropriate. Never pad to a quota. For longer sources, identify coverage and propose further batches.
- Fetch and read supplied URLs. Do not infer source content from titles or summaries. State access limitations and request the relevant excerpt when needed.
- Keep source-supported facts distinct from supplemental knowledge. Flag simplifications, outdated statements, and uncertainty; do not turn questionable claims into authoritative answers.
- Verify version-sensitive behavior against authoritative documentation when available. Cite a version or access date for changing facts such as AWS limits or pricing.
- Briefly propose the learning targets and source issues, then wait for scope approval before drafting. If the user already specifies a clear scope and asks for a draft or immediate creation, proceed without an extra scope gate.

### 3. Draft cards

Use Basic by default. Choose the format that best tests the target:

| Type | Retrieval target |
| --- | --- |
| Concept/mechanism | Explain one relationship or cause |
| Prediction | Determine one outcome of a small code example |
| Diagnosis | Identify a cause from a concrete symptom and context |
| Decision | Select or justify an approach under stated constraints |
| Contrast | Distinguish two easily confused concepts on one dimension |
| Command | Recall an operation given a starting state and desired result |

Do not force every source into every type. Use Cloze only when surrounding context aids recall without revealing the answer. Do not automatically generate reverse cards.

Present drafts using these fields:

- **ID / Type**: stable draft identifier and retrieval type.
- **Front**: a self-contained question or task.
- **Answer**: the minimum required response for successful recall.
- **Extra**: optional explanation, caveat, or example, separate from the grading target.
- **Tags**: useful topic/source tags.
- **Source**: URL and section, supplied text title/heading, or code reference; distinguish supplemental claims.

Use a compact table for simple text cards and labeled blocks for multiline code. Do not sacrifice code readability to fit a table.

## Card-quality rules

1. Test one clearly gradeable retrieval target per card. One target may need a sentence; it need not be a single word.
2. Make the front understandable without other cards or the original chapter. Avoid references such as “this function” without the function.
3. Put necessary assumptions, language/framework version, repository state, and workload constraints on the front.
4. Keep the required answer concise, usually one sentence or a short snippet. Move optional details into Extra.
5. Split by meaning, not arbitrary word counts. Preserve context needed for correctness.
6. Avoid vague prompts such as “Explain HTTP” or “When should I use a cache?”
7. Avoid large lists. Split independent facts unless recalling the complete set is itself useful.
8. Avoid answer leakage, unnecessary duplicates, and cards that only reproduce source wording.
9. For code predictions, show a minimal complete snippet with defined inputs and deterministic behavior. Explain environment-dependent or unspecified behavior rather than inventing an output.
10. For design decisions, specify constraints. If several approaches are defensible, ask for a particular mechanism or accept clearly stated alternatives instead of claiming a universal best answer.
11. For complexity claims, identify the operation, relevant input size, and assumptions such as average versus worst case.
12. Do not treat a teaching implementation as a universal production rule. For example, a chapter using TCP for HTTP/1.x does not imply HTTP/3 uses TCP.

## Examples to imitate

### Git: command with a defined outcome

Bad: “How do you undo a commit?”

Front: “Which Git command creates an inverse commit to undo a published non-merge commit without rewriting history?”

Answer: `git revert <commit>`

Extra: This preserves the existing history and records the undo as a new commit.

### React: one mechanism at a time

Bad: “When do effects run?”

Front: “For React's `useEffect(setup, [roomId])`, which comparison determines whether the dependency changed between renders?”

Answer: React compares the previous and current dependency values using `Object.is`.

Extra: Test cleanup timing and development Strict Mode behavior in separate, appropriately scoped cards.

### HTTP: causal recall

Bad: “Explain HTTP headers.”

Front: “Why does HTTP/1.1 need a Host header when multiple websites share an IP address?”

Answer: To identify which website the client is requesting.

### System design: constrained scenario

Bad: “What is the best way to make payments reliable?”

Front: “A payment API may receive a retry after the client times out. What request identifier lets the server recognize retries of the same logical operation?”

Answer: An idempotency key.

Extra: The server must implement deduplication and consistent handling of that key; merely sending a key is insufficient.

### Java: small code prediction

Front: “In Java, what does this print when run inside a method?”

```java
String a = new String("x");
String b = new String("x");
System.out.println(a == b);
```

Answer: `false`.

Extra: `==` compares object identity here; the two `new` expressions create distinct objects. A separate card can test `equals`.

## 4. Audit before presenting

Revise the draft for correctness, ambiguity, excessive scope, duplicates, answer clues, and useful coverage. Check that supporting context is present and the answer can be graded consistently.

Present the revised cards and only brief notes about unresolved issues or material corrections. Do not narrate internal reasoning. Honor concrete feedback and reuse the user's preferred examples in later batches.

For existing decks, inspect the requested cards before proposing edits. Preserve note identities and review history when editing; do not delete and recreate notes just to change wording.

## 5. Add cards through AnkiMCP

- **User's Reading Inbox workflow:** The `Reading Inbox` deck is a holding area for raw text only. When the user asks to create cards from it, inspect the source notes, derive useful cards, and place each generated card in the existing deck that best matches its subject (for example, Git material goes in `git`). Never put generated cards in `Reading Inbox` and do not create a new deck when a suitable existing deck is available. Treat the request to create cards from the inbox as authorization to create them without an additional approval step; present a concise summary after verifying their destinations. Keep each source note in `Reading Inbox` after card creation, then ask whether the user wants that source note deleted. Delete it only after explicit confirmation, and delete only the source note(s) they approve—not the generated cards.
- Outside the Reading Inbox exception, show the full-JSON draft and wait for approval before importing. If the user has already approved that draft, do not request approval again.
- Use available AnkiMCP tools and their actual schemas; inspect deck names, note types, and fields rather than guessing them.
- Inspect relevant existing notes for likely duplicates before adding to an existing deck. Avoid importing unrelated changes.
- Prefer an existing suitable deck. Create a new deck when requested or clearly appropriate; use tags for narrow topics rather than creating a deck for every source.
- Suggested tags include `topic::http`, `topic::react::effects`, `topic::git::history`, `topic::java::collections`, `topic::aws::iam`, and `source::browser-engineering::chapter-1`.
- If the note type supports Extra and Source, map those fields directly. If it only has Front and Back, put the concise answer first on Back, then separate optional explanation and source visibly. Do not create a custom note type without a relevant user request.
- Preserve code indentation and escape literal HTML characters when fields are rendered as HTML. Use supported code formatting; ensure examples such as `<div>` remain visible as text.
- Batch within the server's actual limits. Inspect per-note results, and reconcile partial success before retrying so retries do not create duplicates.
- Verify the added or updated note IDs and their destination/fields through the available tools. Report actual success and failure counts; do not claim success based only on a request being sent.
- If MCP is unavailable, explain the connection blocker and keep the draft usable. If exporting is requested, use properly escaped TSV/CSV or structured JSON, rather than relying on copying a Markdown table into a spreadsheet.
- Use Anki's supported interface for collection changes, rather than writing directly to its SQLite database. Sync only when requested, and follow any applicable server instructions.

## 6. Improve through review

When a card is repeatedly missed, distinguish a missing concept from a poorly phrased prompt. Clarify or split difficult-to-grade cards, add a discriminating example for confused concepts, and retire low-value material when requested. Reinforce cards with coding, debugging, and design practice.

## References

- Prompting approach: https://forums.ankiweb.net/t/casting-a-spell-on-chatgpt-let-it-write-anki-cards-for-you-a-prompt-engineering-case/27907/1
- Minimum-information and formulation principles: https://super-memory.com/articles/20rules.htm
- Retrieval-prompt design: https://andymatuschak.org/prompts/

The rules above adapt these ideas for technical learning: explicit standards, concrete examples, staged selection and drafting, and revision from actual review experience.
