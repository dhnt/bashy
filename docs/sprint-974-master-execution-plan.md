# Sprint 974 plan: a garage-sale store with simple payment

Outcome: a person opens a garage-sale store from an example, neighbours reserve
items, and pay in cash at pickup or online in one step. dhnt never holds money
or card data.

Owner's go: 2026-12-25. The sprint may start before Sprint 961 finishes. The
contracting half of the old plan is Sprint 988
([plan-contracting-with-bashy.md](plan-contracting-with-bashy.md)).

Owner, 2026-12-25: this sprint closes on end-to-end tests with stand-in
accounts. A real garage sale is a person's own use of bashy, not bashy work: it
is not planned or tracked in this repository, and that person names their site.

## Seats

| Seat | Who | Work |
|---|---|---|
| Supervisor and judge | Claude | rules and cases, verdicts, report to the owner |
| Manager, builder of story 1 | Codex | payment options and the Stripe script |
| Builder of story 2 | Muse | the store; public code only |
| Security reader | Antigravity | one read of the payment code |

At most two builders at once, counted across the running sprints. Own clones only.

## What exists

- `examples/storefront`: catalog with price, stock and condition, pickup orders
  that hold stock, cash at pickup, order number, staff page, facets, a contract.
- `STOREFRONT_CHECKOUT_URL`: one link for the whole shop, not per item.
- `optional/stripe`: the managed Stripe CLI, test mode only. Not used here.
- Riverside Bikes is a fixture of the release tests, so it is not changed.

## Story 1: payment options, one part for two uses (e94814428b5e)

A payment option is data: a kind, a label, and a link or a line of text. The
store shows the seller's options; a direct hire (Sprint 988) shows the
contractor's. Someone hired through a contracting site is paid on that site.

| Option | How | First version |
|---|---|---|
| Cash | text | yes, the default for pickup |
| Stripe Payment Link | link made by the script; cards, Apple Pay, Google Pay, Cash App Pay | yes |
| PayPal or Venmo link | the person pastes their own link | yes, as data |
| Zelle | text, "send to ..."; no website checkout was found | yes, as data |
| Square | much the same as Stripe | no |
| Google Checkout | closed in 2013 | no |

The skill-script creates, lists and deactivates links, reads payments and refunds.

Cases:

1. Creating a link and refunding wait for the owner's approval, with item and amount shown.
2. A repeated request creates one link and one refund.
3. A link takes one payment, then closes with a "sold" message.
4. An item counts as paid only when Stripe reports the payment, never from the return page.
5. The key is a restricted one in the secret store; it is never printed or logged.
6. A payment link must be https; text options are shown as text, never as markup.
7. With no online option set, the store offers cash and nothing breaks.

## Story 2: the garage-sale store (ed642c41e24a)

A new example made from Storefront, in the folder `garage-sale`. The example has
no brand: the site's name is a setting, chosen by whoever opens the store, and
shown on the page, the order and the agent document.

- `catalog/` has one entry per item: photo, name, price, condition, pickup or shipping.
- The buyer reserves first, which holds the item, then chooses cash or "Pay now".
- Shipping is a second Stripe link with a flat charge and an address form. The
  store itself never asks for or keeps an address.

Contract first. Cases:

1. Two buyers cannot reserve the same single item.
2. "Pay now" shows only after a reservation, and only to the buyer who made it.
3. Cancelling a reservation puts the item back and closes its open links.
4. Staff mark an item sold; a paid order names its payment.
5. The pickup place shows only after a reservation.
6. Location and device data are removed from photos before they are served.
7. The owner adds, changes and removes an item by a verb and by a shape wish.
8. Every case of the Storefront contract that still applies passes.
9. The owner sets the site's name by a verb and by a shape wish. Until then the
   page says "Garage sale" and Today reminds the owner to choose a name.

Where: only in `dhnt/examples`, never in `bashy/examples`, so the move of
Sprint 987 has nothing extra to carry. The Stripe script goes there too. The
Storefront folder is read, not edited. Running the store by name on a clean
machine needs stories 1 and 2 of Sprint 987, a newer pinned commit and a bashy
release; until then it is tested from a checkout.

Agreed with the supervisor of Sprint 987, 2026-12-25: new folders go to `main`
of `dhnt/examples`, one commit per folder, rebased before each push, with
`test_catalog.py` green. Each has an entry in `catalog.yaml`, and a
`register.sh` if it has a command. The Go module name is
`github.com/qiangli/bashy/examples/NAME`. Existing folders are left alone.

## Story 3: end-to-end tests, then close (218ee215fbce)

One run drives the store as people and agents would, through its pages and its
verbs, with no person present. Stand-ins: an owner, a helper, two buyers and a
stranger, and a local Stripe that keeps state and can fail on request. No real
account, no money and no outside network. Approvals are answered by a test delegate.

| Case | Journey | Passes when |
|---|---|---|
| E1 Open | From the example's source, the owner names the site and adds three items with photos | The name and items show on the page and in the agent document; photos carry no location |
| E2 Cash | Buyer A reserves an item; the helper marks it sold for cash | A sees order number, total, place and hours; the item is gone for B |
| E3 Online pickup | Buyer A reserves and pays by link | Sold only after Stripe reports the payment; the link is closed |
| E4 Shipping | Buyer B reserves and pays with the flat charge | The total includes the charge; the store holds no address |
| E5 Refund | The owner refunds E3 | One refund after approval; the order says refunded; the item returns only if the owner relists it |
| E6 Race | A and B reserve the same item at once | Exactly one succeeds; the other is told it is taken |
| E7 Left unpaid | A reserves, never pays, and the owner cancels | The item is back and its links are closed |
| E8 Bad moments | Stripe times out, answers twice, or reports a second payment | One link, one refund; the second payment is raised to the owner, never dropped |
| E9 Refusals | A stranger reads orders, opens another buyer's payment link page, forges a "paid" return | Each is refused and nothing changes |
| E10 No Stripe | No key set; PayPal, Venmo and Zelle details pasted in | The store sells; pasted text shows as text |
| E11 Shape | The owner asks for a new name and price through a shape wish | Verified, approved, live, and undone |
| E12 Hosted | E1 and E2 through a paired outpost and a stand-in hub, by a member and a stranger | Same results, and each sees only what their role allows |

Where: E1 to E11 live with the example and run by `bashy dag -f spec/dag.md e2e`.
E12 reuses the hosted starters harness on the gate lane, so its containers never
run on a dev box.

Close when: every case passes by name on one commit, the contract judge passes on
that commit, the security read has no open finding, and each issue found is fixed
or filed. The example's README says what stand-ins cannot prove, so an owner tries
a payment in Stripe's test mode before selling.

## Prior art and pitfalls

Read 2026-12-25: Stripe docs for creating and customizing Payment Links and
payment method support; PayPal, Square and PNC (Zelle) product pages.

- Stripe Payment Links have a payment limit, an address form, shipping rates and a closed message.
- Stripe does not list the US among the countries whose accounts can take PayPal, so PayPal is its own link.
- Pitfalls: marking an item sold from the return page, sending twice on retry,
  a key with full rights, and photos that reveal a home address.
- Taken: hosted payment pages. Not taken: wallet buttons in our own page, a cart, any card form.

## Not in this sprint

Food, a marketplace, delivery booking, tax handling, PayPal or Square scripts.

## Checks and the way back

Stand-ins for every case; no real account is needed to close.
The store's contract judge and E1 to E11 run in the builder's clone. Way back: deactivate the
link and the store is cash only. No release and no deploy in this sprint.
