---
id: 748f453db7b9
kind: feature
title: 'M1 item records in the directory: publish, search, withdraw, expiry'
seq: 4908
status: done
priority: p1
labels:
    - marketplace
created: 2026-12-19T18:33:52.123919Z
assignee: codex-gpt6.3-astra
sprint: 939
sprint_id: 5790ef9d-2bd5-5259-87df-af651e8e3bf3
sprint_title: 'Agentic marketplace: publish and find items, star ratings'
points: 8
closed: 2026-12-23T21:10:16.839745Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T21:10:09.180585Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

One signed item record in the directory: title, price, currency, condition, coarse area, expiry, and where to order. Verbs: publish an item, search with price and area filters, withdraw. An expired item is not returned.
Contract first. Signed by the seller, account required for publish, size-capped. Search stays open and unranked. Existing person and app listings must verify and read exactly as today; one bad record must not fail a whole search.
Recheck prior art with a few searches and record it here.
The hosted half is planned outside this public repository. Build and test against a fake hub that follows the public wire contract. NO deploy and no release: a hosted change is done when merged to dev, and ships with the next release train.
Tests per verb: unsigned, expired, oversized and wrong-owner records are refused.
Cut: the seller entry, publishing a whole shop catalog, a new report verb (the existing delist path stays), rating summaries.

## Original scope (background only)

Story 1 of docs/plan-agentic-marketplace.md. bashy directory publish --item, search with price/area/condition filters, withdraw, expiry, report leading to the existing delist path. Signed by seller, account required, size-capped. The hub keeps one seller entry (card, listings with status, reports and delists, rating summary), published like a creator's home. Storefront verb publishes its in-stock catalog as item records and withdraws sold-out ones. Directory and storefront contracts first. Tests per verb incl. refusal of unsigned, expired, oversized records. Recheck prior art (ACP, AP2, schema.org Offer) and record it here.

## Prior art rechecked 2026-12-23

[ACP](https://www.agenticcommerce.dev/docs) keeps checkout with the seller.
[AP2](https://ap2-protocol.org/) binds checkout consent to purchase details.
Use the seller's current price for the budget decision and keep payment out
of discovery. [Offer](https://schema.org/Offer) maps price, priceCurrency,
itemCondition and validThrough to price_cents, currency, condition and expires.
