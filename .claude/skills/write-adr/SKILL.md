---
name: write-adr
description: Records a Dabba architecture decision as docs/adr/NNNN-title.md from docs/adr/template.md — next number, status/date, context/decision/alternatives/consequences, index row, and links from the spec. Use when asked to write/record an ADR, when choosing a dependency, vendor (payment gateway, maps, SMS/WhatsApp), stack, storage, hosting or data-retention approach, or when a design says "ADR needed".
---

# Write an ADR

Format: `docs/adr/template.md`. Examples: `docs/adr/0005-double-entry-ledger-in-paise.md`.

## Steps
1. **Not already decided?** Read `docs/adr/README.md`. Amend an existing ADR only while it is `proposed`; otherwise write a new one that supersedes it.
2. **Next number:** `ls docs/adr/[0-9][0-9][0-9][0-9]-*.md | sed 's|.*/||' | sort | tail -1` → +1, four digits.
3. **File** `docs/adr/NNNN-short-kebab-title.md` from the template, 5–20 lines:
   - Title: `# NNNN — <decision as a statement>`.
   - `**Status:**` `proposed` → `accepted` on approval; a replaced ADR gets `superseded by NNNN`. `**Date:**` today.
   - **Context:** the forces — requirement IDs, invariants (`INV-n`), client quotes from `docs/discovery/`, open questions (`Q-…`).
   - **Decision:** specific enough to implement (library + version range, module, data shape, config).
   - **Alternatives considered:** each with the reason it lost (cost, ops burden, offline support, India availability, privacy).
   - **Consequences:** what gets easier/harder; follow-up tasks.
4. **Index:** add a row `| NNNN (linked to its file) | <decision> | <status> |` to `docs/adr/README.md`.
5. **Link** from the spec's `design.md` §9, and from `docs/SDD.md` §13 once accepted.

## Verify
```bash
bash scripts/check-docs.sh    # index complete, links resolve
```
