---
id: ed642c41e24a
kind: feature
title: 'Neighborhood shop: garage-sale style selling, pickup nearby or shipping for an extra charge'
seq: 5178
status: todo
priority: p1
labels:
    - shop
created: 2026-12-24T07:53:13.882465Z
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'First real paid run: a test shop with one-tap payment, and one job on Freelancer.com in both directions'
---

Owner direction, 2026-12-23: the first real shop is garage-sale style. (a) Buyers in the near neighborhood pick up. (b) Others pay extra for shipping. It can sell home-made food, used items and hand crafts ("Etsy, but pickup"). It avoids head-on competition with eBay or Shopify, and it could bring many people on board.

What the storefront starter has today: a catalog with price, stock and an optional condition ("Used, good condition"), pickup orders that reserve stock, visit booking, an order limit agreed by the buyer, and staff, member and visitor views. Payment is arranged with the shop. The artisan starter covers works and offers.

What is missing for this: a choice at order time between pickup and shipping, a shipping charge set by the owner per item (or "pickup only", which suits food), the buyer's address taken only for shipping, and the total including shipping shown before the buyer agrees to it.

Smallest first step: pickup only works now, so the owner can open with it. Shipping is one addition to the order form, the order record and the agent document /catalog.json.

To settle with the owner before building: how a shipped order is paid before it is sent (a payment link per order is the cheapest); how near "near" is, and that the pickup address is shown only after the shop accepts the order; selling home-made food has local rules that differ by place, so the shop should let the owner state ingredients and allergens, and the owner checks what their place allows.

Prior art is not recorded yet and is due before the story is dispatched. Depends on e47358d9005a: today the starter refuses a new product.
