# Security policy

Dabba handles personal data (names, phone numbers, home and office addresses, allergy and diet information) and money (prepaid balances, refunds, cook bank/UPI details). Please disclose privately.

## Reporting a vulnerability
**Do not open a public issue.** Use **Security > Advisories > Report a vulnerability** on this repository, or contact @nikhiltidke-coditas for a private channel. Never include real customer, cook or payment data in a report.

## Data Dabba will handle
| Data | Class | Protection (to be designed in the owning spec) |
|---|---|---|
| Phone, name | Personal | Role-based access; masked in logs |
| Home/office addresses, delivery location | Personal | Visible to the assigned rider only for the day's run |
| Allergies, diet (Jain etc.) | Sensitive (health-adjacent) | Visible to the assigned cook as dish constraints; never in analytics exports |
| Bank account / UPI ID (cooks, riders) | Financial | Encrypted at rest; finance role only; last 4 shown |
| Payment instruments (subscribers) | Financial | Never stored; gateway tokens only |
| Delivery photos (reception handoff) | Personal | Short retention (TBD) |

Response targets are set when the first release ships.
