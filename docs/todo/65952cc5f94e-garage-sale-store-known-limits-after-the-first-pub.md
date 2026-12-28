---
id: 65952cc5f94e
kind: bug
title: 'Garage sale store: known limits after the first publication'
seq: 1798146194
status: todo
priority: p2
created: 2026-12-28T03:31:26.081297Z
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'A garage-sale store example: reserve, then pay in cash or online in one step'
---

Found by the independent retest of commit 3d878ce (stand-in Stripe, one Mac). None of these holds up the publication. In this order:

1. Posting refuses eBay and Etsy links. A long item number in a link is taken for a phone number (https://www.ebay.com/itm/123456789012, https://www.etsy.com/listing/1234567890/lamp). Only Facebook Marketplace item links are excepted. Wanted: item numbers in links of known sale sites are accepted; wa.me links stay refused.
2. Two online payments for one order: after the owner returns the extra one in the Stripe dashboard, the notice "Stripe reported a second payment" stays and "Mark picked up" is refused. The status check stops at the second payment and never asks Stripe for its refund. Rare, because each link allows one payment. Cash plus one returned online payment works.
3. payment_options in catalog.json: only the link is checked. An unknown kind, a missing label, an option with neither text nor link, a link for cash or Zelle, and a self-made "stripe" option are accepted; the setting STOREFRONT_PAYMENT_OPTIONS refuses all of them. Wanted: the same rules in both places.
4. Cash recorded under a swapped Stripe key: "Mark picked up" is refused until the next payment check, up to about a minute, and the message does not say so.
5. A posting sheet made without STOREFRONT_URL does not say that sold or reserved items were not checked.
6. A PNG with a see-through background is shown on black. Wanted: white.
7. The page after booking a visit is still titled "Storefront" instead of the shop's name.

Acceptance: a test for each point that fails before and passes after; the existing end-to-end cases and the 27 contract checks still pass.
