# Money rules (ADR 0005, INV-4, INV-5)

- **Integer paise everywhere.** Store, compute and send amounts as integers in paise (`amount_paise`). No floats, no decimals in storage. Rupees are a display concern only.
- **Double-entry, append-only.** Every money movement is a ledger transaction whose entries sum to zero. Entries are never updated or deleted; mistakes are fixed with a reversing transaction that references the original.
- **Accounts, not balances.** A balance (wallet, cook payable, commission earned) is the sum of its entries. A cached balance must be recomputable from the ledger and checked by a reconciliation job.
- **Advance is a liability.** Subscription payments credit the subscriber's wallet (liability). Revenue and cook payable are recognised only when a meal order is delivered (ADR 0007).
- **Price snapshot.** A meal order stores `price_paise` and `commission_paise` at confirmation (INV-7). Later price or commission changes never touch it.
- **Rounding.** Round once, at the meal-order level, with the rule in `packages/shared/money`. Never round aggregates.
- **External references.** Every transaction from the outside world carries the gateway/bank reference and is idempotent on it (webhooks can repeat).
- **Who can post.** Only the ledger module writes entries. Manual adjustments need the finance role, a reason, and appear in the audit log.
- **Tests.** Every new posting rule has a test that asserts the transaction balances and the affected account balances, including a replay (idempotency) case.
- Use the `ledger-change` skill for any change here.
