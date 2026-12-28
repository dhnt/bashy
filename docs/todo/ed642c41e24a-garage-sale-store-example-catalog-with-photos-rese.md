---
id: ed642c41e24a
kind: feature
title: 'Garage-sale store example: catalog with photos, reserve first, then cash at pickup or Pay now, shipping for a flat charge'
seq: 5178
status: done
priority: p1
labels:
    - shop
created: 2026-12-24T07:53:13.882465Z
assignee: pool-6xco5cnt72iyfaix
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'A garage-sale store: reserve, then pay in cash or online in one step, with first real sales'
depends:
    - e94814428b5e
closed: 2026-12-28T04:28:52.121489Z
closed_by: pool-6xco5cnt72iyfaix
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T22:40:22.830789Z
---

Rescoped with the owner's go, 2026-12-25. A new example in dhnt/examples made from Storefront; Riverside Bikes is not changed. Contract first; cases 1 to 8: docs/sprint-974-master-execution-plan.md, story 2. Builder: Muse. No food in this sprint. The site name is a setting chosen by whoever opens the store; the example has no brand.

## Earlier text

Owner direction, 2026-12-23: the first real shop is garage-sale style. (a) Buyers in the near neighborhood pick up. (b) Others pay extra for shipping. It can sell home-made food, used items and hand crafts ("Etsy, but pickup"). It avoids head-on competition with eBay or Shopify, and it could bring many people on board.

What the storefront starter has today: a catalog with price, stock and an optional condition ("Used, good condition"), pickup orders that reserve stock, visit booking, an order limit agreed by the buyer, and staff, member and visitor views. Payment is arranged with the shop. The artisan starter covers works and offers.

What is missing for this: a choice at order time between pickup and shipping, a shipping charge set by the owner per item (or "pickup only", which suits food), the buyer's address taken only for shipping, and the total including shipping shown before the buyer agrees to it.

Smallest first step: pickup only works now, so the owner can open with it. Shipping is one addition to the order form, the order record and the agent document /catalog.json.

To settle with the owner before building: how a shipped order is paid before it is sent (a payment link per order is the cheapest); how near "near" is, and that the pickup address is shown only after the shop accepts the order; selling home-made food has local rules that differ by place, so the shop should let the owner state ingredients and allergens, and the owner checks what their place allows.

Prior art is not recorded yet and is due before the story is dispatched. Depends on e47358d9005a: today the starter refuses a new product.

Triage 2026-12-27: waits for e94814428b5e. e47358d9005a, named above, is done. Storefront still has bug 1214f3eebb71: reloading the page after an order can send it again. Do not copy it: a reload must not make a second reservation. The fix in Storefront itself stays with that bug.

- 27 Dec: the independent run of E1 to E14 on examples 845cbf6 passes 5 of 14 fully. The garage-sale example does not exist yet (payments went into storefront), so this story is not complete. Repair running; evidence ~/.bashy/handoff/s974-e2e/evidence.
