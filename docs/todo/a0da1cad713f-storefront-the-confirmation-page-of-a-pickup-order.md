---
id: a0da1cad713f
kind: feature
title: 'Storefront: the confirmation page of a pickup order shows the order and says cash at pickup'
seq: 5179
status: done
priority: p1
labels:
    - shop
reporter: instance/b0c5fd5c-40f7-410e-8824-73ddcb8f2919
created: 2026-12-24T07:56:36.787637Z
assignee: claude-fc54dc6e
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T08:39:36.665517Z
closed_by: codex-gpt6.3-astra
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T08:38:13.543197Z
parent: ed642c41e24a
depth: 1
---

Owner, 2026-12-23: for pickup, cash is accepted at pickup; the shop only needs to show a confirmation page.

Today: a browser order without online payment already works, but the page says only "Pickup order placed." with a link back to the catalog (cmd/server/main.go, render "confirmation"). The receipt with items and total is already made for the order (pickupReceipt), so nothing new has to be stored.

Done when the page shows the items, the total, "Pay in cash when you pick up", the opening hours and an order number the buyer can name; the terms in /catalog.json say cash at pickup; one test covers it. No payment code, no shipping.
