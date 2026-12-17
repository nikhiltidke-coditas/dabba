---
description: Turn a client call transcript or meeting notes into discovery notes, ASR corrections, tensions and prioritised open questions — and mark questions the call answered
argument-hint: <path to transcript/notes, or paste it after the command>
---
Input: $ARGUMENTS

1. Read the input (a file path, or the pasted text). Read `docs/discovery/` (existing notes and `open-questions.md`), `docs/domain/invariants.md` and `docs/domain/glossary.md`.
2. Use the `architect` agent (stage 0 in its definition) to write `docs/discovery/YYYY-MM-DD-<topic>.md` (today's date) with: people and roles, transcript corrections (ASR mistakes, marked ⚠ when unsure), raw requirements by actor (subscriber, cook, rider, ops, finance) with IDs, conflicts between speakers, tensions between requirements, and what changes for the specs or invariants.
3. Update `docs/discovery/open-questions.md`: add new questions (next ID in the right group, priority P0/P1/P2, who to ask); mark answered ones `✅ <answer> (who, date)` and link the note. Update the matching row in `docs/discovery/mvp-assumptions.md` (confirmed, or the new value).
4. If an answer changes a draft spec, an invariant or PLAN.md, list the affected files and proposed edits. Do not apply them.
5. Show the user: summary, new/answered questions, conflicts that need a decision, proposed edits. **Stop and wait.**
