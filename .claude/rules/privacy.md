# Privacy rules (DPDP Act, 2023)

- **Minimise.** Collect only what a feature needs. No date of birth, gender, or precise live location of subscribers unless a spec justifies it.
- **Diet and allergy data is sensitive.** Store per member; show to the assigned cook only as dish constraints for that day; never in logs, analytics or exports beyond what finance/ops need.
- **Addresses** are visible to a rider only for meal orders on their current run, and hidden after the run closes.
- **Bank/UPI details** (cooks, riders): encrypted at rest, finance role only, last 4 characters in UI and logs.
- **Payment instruments** are never stored; only gateway tokens/references.
- **Logs** never contain phone numbers, addresses, diet data or bank details. Log IDs.
- **Photos** (reception handoff proof) are served only via authenticated routes and have a retention period.
- **Consent** is captured at sign-up for the stated purposes; deleting an account anonymises personal data but keeps ledger entries (legal retention).
- **Test data** is synthetic. Never commit real pilot data; anonymise samples first.
- Use the `privacy-check` skill for changes touching personal data.
