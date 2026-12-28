---
id: e94814428b5e
kind: feature
title: 'Payment options, one part for the store and direct hires: cash, a Stripe link by skill-script, or pasted PayPal, Venmo or Zelle details'
seq: 5178
status: done
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T07:47:50.557941Z
assignee: pool-6xco5cnt72iyfaix
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'A garage-sale store: reserve, then pay in cash or online in one step, with first real sales'
closed: 2026-12-28T04:28:50.383567Z
closed_by: pool-6xco5cnt72iyfaix
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T22:40:21.62743Z
---

Rescoped with the owner's go, 2026-12-25. Rule, cases 1 to 7, prior art and pitfalls: docs/sprint-974-master-execution-plan.md, story 1. Builder: Codex. Where the earlier text differs, the plan holds.

## Earlier text

Prior art (sources read 2026-12-23):
- Google Checkout closed on 2013-11-20. Google Pay is not a processor: it hands a token to a payment provider.
- Stripe Payment Links are pages hosted by Stripe. Apple Pay works there without setup; Google Pay is switched on in the payment method settings and needs no code. No domain registration for a link. A link can be limited to one payment, collects the shipping address and shows a "sold" message. Refunds are possible from the dashboard; the fee is not returned.
- US price 2.9% + 30 cents for a domestic card. An unregistered person can sign up as an individual.
- Embedding wallet buttons in our own page needs domain registration and code: not taken.
- Square and PayPal links are alternatives; not taken for the first run.

Take: a skill-script that creates, lists and deactivates links and reads payments (extends 1287754c0702); the storefront item carries the link as data (d23a23434ecc). Creating a link and refunding ask the owner first, with amount and item shown. Restricted key in the secret store; test mode first; repeat-safe request keys. Item marked sold only after Stripe reports the payment, never from the return page. dhnt stays out of the payment itself (owner ruling 2026-12-11): no card data, no held money, no dhnt fee.
Test: loopback stand-in for every case, then Stripe test mode, then one real item.

Triage 2026-12-27: first in the sprint; nothing blocks it. This is the one Stripe Payment Link script. 1287754c0702 keeps balance, invoices and failed payments, d23a23434ecc keeps the link in Storefront, Professional and Artisan, 69b8d6a619ac keeps person-to-person requests, and 6e1a18996b0e (Sprint 891) reuses this script or gives it to this story, never a second one.
