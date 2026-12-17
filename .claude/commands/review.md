---
description: Review current changes for bugs, contract drift, security/privacy and business-invariant violations
---
Run the `code-reviewer` and `domain-auditor` agents **in parallel** on the current changes (git diff against `main`, otherwise the files changed in this session). Merge their findings, most-severe first, with file:line. Any domain-auditor BLOCK is blocking. Do not apply fixes unless the user asks.
