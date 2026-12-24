---
id: e94814428b5e
kind: feature
title: 'Shop payment by link: Apple Pay, Google Pay and cards through a Stripe Payment Link per item'
seq: 5178
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T07:47:50.557941Z
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'First real paid run: a test shop with one-tap payment, and one job on Freelancer.com in both directions'
---

Prior art (sources read 2026-12-23):
- Google Checkout closed on 2013-11-20. Google Pay is not a processor: it hands a token to a payment provider.
- Stripe Payment Links are pages hosted by Stripe. Apple Pay works there without setup; Google Pay is switched on in the payment method settings and needs no code. No domain registration for a link. A link can be limited to one payment, collects the shipping address and shows a "sold" message. Refunds are possible from the dashboard; the fee is not returned.
- US price 2.9% + 30 cents for a domestic card. An unregistered person can sign up as an individual.
- Embedding wallet buttons in our own page needs domain registration and code: not taken.
- Square and PayPal links are alternatives; not taken for the first run.

Take: a skill-script that creates, lists and deactivates links and reads payments (extends 1287754c0702); the storefront item carries the link as data (d23a23434ecc). Creating a link and refunding ask the owner first, with amount and item shown. Restricted key in the secret store; test mode first; repeat-safe request keys. Item marked sold only after Stripe reports the payment, never from the return page. dhnt stays out of the payment itself (owner ruling 2026-12-11): no card data, no held money, no dhnt fee.
Test: loopback stand-in for every case, then Stripe test mode, then one real item.
