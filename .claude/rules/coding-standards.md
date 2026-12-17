# Coding standards

Stack-specific sections are added when ADR 0004 is accepted. Until then these apply everywhere.

## General
- Match the surrounding code: naming, comment density, idioms. Comments explain *why*, not what.
- Use the words in `docs/domain/glossary.md` for types, tables, endpoints and UI copy (`member`, not `user` for an eater; `meal order`, not `order`).
- No new dependency without an ADR.
- Config and secrets come from environment variables read in one config module per service; never hardcode.

## Time
- Store and send timestamps as ISO-8601 UTC.
- Business dates (`service_date`), cutoffs and delivery windows are computed in `Asia/Kolkata` with the shared calendar. Never use the server's local time zone.
- A `service_date` is a plain date (`YYYY-MM-DD`), not a timestamp.

## Money
See `.claude/rules/money.md`. Short version: integer paise, ledger only, no floats.

## API
- Errors: 400 validation · 401 unauthenticated · 403 role · 404 missing · 409 invalid state transition or invariant violation (with a machine-readable `code`, e.g. `CAPACITY_EXCEEDED`, `DIET_CONFLICT`, `AFTER_CUTOFF`) · 422 business rule · 429 rate limited.
- Every mutation from a field app accepts an `Idempotency-Key` header.
- Responses go through explicit serializers that list fields; never return raw rows.
- Every state change writes an audit record (INV-14).

## Apps
- Every screen handles loading, error, empty and offline states; buttons are disabled while busy.
- Show money with the shared formatter (`₹1,234.50`); never format paise by hand.
- Diet and allergen information is shown, not hidden, wherever a meal is chosen, assigned or cooked.
- Copy must be simple (many cooks and riders are not tech-savvy); Hindi/regional language support is decided in spec 001.
