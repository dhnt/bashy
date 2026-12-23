---
id: f104743f6de1
kind: test
title: A13 Verify metered service use for a circle, and how a paid item is paid
seq: 4745
status: todo
priority: p2
reporter: claude-fable5.2
created: 2026-12-17T11:16:59.962426Z
---

Triage 2026-12-23: Sprints 956 and 965 test most of this (metered offers across owners; budget to payout). Check only what is left after them.

## Original text

Owner, 2026-12-17: needed before the pilot (docs/plan-everyday-users-2026-12.md sections 8 and 11). Verify what ships; build nothing new here. A gap found is recorded with its root cause and filed as its own todo. This takes over check (3) of B0 (8c4837cbe812), added under plan section 8.

Part 1, metered service use. What exists: 'bashy offer NAME --circle C --for DURATION' (a model, tool or agent offered as a metered typed tool call), 'bashy offer usage', 'bashy offer ledger'; record docs/sprint-739-report.md. Verify, unattended with fake accounts: (a) a model or GPU tool offered to a circle named contributor is callable by a member of that circle and by nobody else; (b) each call is measured on both sides and the two totals agree; (c) the member never receives a credential; (d) the offer ends at its lifetime; (e) a cap per member: a stated amount of use (GPU hours or tokens) after which calls are refused with an error that says why and what to do; (f) removing the member from the circle ends access at once. Expected gap: (e), a cap per member, may not exist; if so say what the smallest change is.

Part 2, payment. dhnt keeps no money balance and stays out of payment; a paid item is paid through the venue it was posted on. Verify, with fakes and no real money: (a) for a contracting site, the client steps bashy supports through an official route (fund, release on acceptance), each a person-approved action; (b) for a repository bounty, the same on the bounty venue; (c) what the existing payment tools in bashy cover (the stripe tool; the payments work recorded in docs/plan-student-startup-integrations.md) and whether any of it is needed at all; (d) the record kept on the story when an item is paid: who, which venue, when, never an amount held by dhnt. A real payment is the owner's own approved action and is not part of this check.

Outcome: one table per part, works / works with a named fallback / missing, in the plan doc; the pilot offer is worded only from what works.

Owner decision, 2026-12-17 (plan section 12): dhnt records a ledger and the app pays. Part 2 therefore also verifies, with fakes: (e) a ledger record per paid item (who, which app and story, what was agreed, accepted when, paid when) and whether the existing usage ledger behind "bashy offer ledger" can carry it; (f) in-app payout, the preferred way: an app whose owner has connected their own payment provider pays the person whose shaping was accepted, as the owner-approved action after acceptance; what exists for this in the starter apps and the payment tools, and the smallest gap; (g) nothing is paid without the owner approval; dhnt holds and moves no money in any path.

Owner correction, 2026-12-17 (plan section 12): in-app payment has two purposes and an app supports both: payout to contributors, and payment from customers or consumers where the app needs it. Part 2 also verifies, with fakes: (h) a customer payment in an app that asks for one (for example an order in the storefront starter) goes to the app owner own provider directly; an app that needs no payment asks for none; dhnt holds and moves no money in this direction either.

Owner, 2026-12-17 (plan section 12): payment is a shapeware feature, one part in the shared kit for every app, not built per app. The outcome table therefore also says, for each operation, whether a command with --json output and a shared part exist today, so the gap is stated in those terms.

Revised 2026-12-17 (plan sections 8 and 13): the allowance in Part 1 is a free benefit of the contributor circle, not payment, and is served from machines dhnt owns through the peer pool, never from a vendor promotional credits. Verify Part 1 on that route: a model or GPU tool on an owned machine offered to the circle. Service use is no longer a form of payment, so Part 2 covers cash only.

Added 2026-12-17 (plan section 15, every sprint has a budget in dollars): Part 2 also checks (i) that neither the sprint card nor a story carries a dollar amount today, and the smallest change that would let a sprint hold a budget and a story a fixed price, with the card showing budget, committed, paid and remaining, and the ledger reading them; story prices never exceed the sprint budget; a story with no price is not paid work.

Added 2026-12-17 (plan section 15, amounts: a range, decided later): the field check in Part 2 (i) covers a range on the sprint or category, a weight per story, and the price that follows from an accepted bid, not only a single budget and fixed prices.
