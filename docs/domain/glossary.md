# Glossary (ubiquitous language)

Use these words in code, APIs, UI copy and docs. One concept, one name.

| Term | Meaning | Not to be confused with |
|---|---|---|
| **Cook** | A home cook selling through Dabba. Owns menu, price, capacity | Kitchen (the cook's place; a pickup point) |
| **Subscriber** | The account that pays for a subscription | Member |
| **Member** | A person who eats on a subscription. A group subscription (flatmates, family) has several. Diet profile is per member | Subscriber |
| **Subscription** | A prepaid plan with one primary cook, a set of members and a default delivery address | Meal order |
| **Wallet** | Subscriber's prepaid balance (a liability in the ledger) | Revenue |
| **Working day** | A day on which lunch is guaranteed (calendar TBD, Q-C5) | Calendar day |
| **Cutoff** | Last time a skip/pause/redirect for a day is free (Q-C1) | Delivery window |
| **Skip** | No meal for one member/day | Pause (a date range) |
| **Pause** | No meals for a date range (e.g. holiday) | Cancel |
| **Redirect** | Deliver a specific day to a different saved address | Address change (permanent) |
| **Meal order** | One meal for one member on one day, created at cutoff. Unit of billing, allocation and delivery | Subscription |
| **Capacity** | Max meals a cook will make on a day (declared by the cook) | Demand |
| **Allocation** | Assigning meal orders to cooks within capacity | Reassignment |
| **Reassignment** | Moving meal orders to a backup cook when the primary cook can't cook | Allocation |
| **Backup cook** | A cook with spare capacity who can take reassigned meals | — |
| **Run** | One rider's ordered list of pickups and drops for a day | Route (geography) |
| **Pickup / Drop** | Rider collects from a kitchen / hands over at an address | — |
| **Reception handoff** | Drop to an office reception instead of the member | Drop |
| **Box** | A returnable steel tiffin box, tracked as an asset | Meal |
| **Custody** | Who currently holds a box | — |
| **Incident** | A late, wrong or missing meal (or other failure) needing action | Complaint (customer's report of one) |
| **Attribution** | Deciding which party (cook, rider, Dabba) caused an incident | — |
| **Compensation** | Credit or refund to a customer for an incident | Refund (return of unused advance) |
| **Commission** | Dabba's share per delivered meal | — |
| **Payout** | Weekly transfer to a cook (or rider) | — |
| **Trial** | Free introductory meals, once per person | — |
| **Ops** | Rahul's operations team; uses the ops console | Admin |
| **Finance** | Shatakshi; uses the finance views in the ops console | — |
| **Paise** | Integer money unit (₹1 = 100 paise). All amounts are stored in paise | Rupees (display only) |
