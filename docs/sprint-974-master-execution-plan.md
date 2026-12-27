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

## Triage, 2026-12-27

| Order | Story | Priority | State |
|---|---|---|---|
| 1 | 1, `e94814428b5e` payment options | p1 | can start |
| 2 | 4, `b6d0dde7422b` posting part | p1 | recipe format, sheet and approval first, because Sprint 988 waits for them; the parts that read the catalog follow the store |
| 3 | 2, `ed642c41e24a` the store | p1 | waits for payment options; can run beside the posting part |
| 4 | 3, `218ee215fbce` end-to-end tests | p2 | waits for the other three |

Overlaps settled: there is one Stripe Payment Link script, built in story 1.

- `1287754c0702` keeps balance, invoices and failed payments; `d23a23434ecc` adds the options to the older starters.
- `69b8d6a619ac` keeps person-to-person requests; `6e1a18996b0e` (Sprint 891) makes no second Stripe script.
- `1214f3eebb71`, a reload that repeats an order, is a Storefront bug. The new store must not inherit it.

## Seats

| Seat | Who | Work |
|---|---|---|
| Supervisor and judge | Claude | rules and cases, verdicts, report to the owner |
| Manager, builder of stories 1 and 4 | Codex | payment options and the Stripe script; the posting part |
| Builder of story 2 | Muse | the store; public code only |
| Security reader | Antigravity | one read of the payment code and of direct posting |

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

Where: only in `dhnt/examples`. The Stripe script goes there too. The
Storefront folder is read, not edited. Running the store by name on a clean
machine needs a newer pinned commit and a bashy release; until then it is tested from a checkout.

Sprint 987 is done, so existing folders may be edited too. New folders go to `main`
of `dhnt/examples`, one commit per folder, rebased before each push, with
`test_catalog.py` green. Each has an entry in `catalog.yaml`, and a
`register.sh` if it has a command. The Go module name is
`github.com/qiangli/bashy/examples/NAME`.

## Story 3: end-to-end tests, then close (218ee215fbce)

One run drives the store as people and agents would, through its pages and its
verbs, with no person present. Stand-ins: an owner, a helper, two buyers and a
stranger, and a local Stripe and a local Facebook Page that keep state and can fail on request. No real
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
| E13 Sheets | The owner opens sheets for the sale and for one item, for Facebook and Nextdoor | Texts fit the limits, hold no address or contact details and link to the store; nothing is sent |
| E14 Post for me | The owner approves a post to a stand-in Facebook Page; it times out once, then the item sells | One post exists; without approval there is none; Today lists it as needing an update |
| E12 Hosted | E1 and E2 through a paired outpost and a stand-in hub, by a member and a stranger | Same results, and each sees only what their role allows |

Where: E1 to E11, E13 and E14 live with the example and run by `bashy dag -f spec/dag.md e2e`.
E12 reuses the hosted starters harness on the gate lane, so its containers never
run on a dev box.

Close when: every case passes by name on one commit, the contract judge passes on
that commit, the security read has no open finding, and each issue found is fixed
or filed. The example's README says what stand-ins cannot prove, so an owner tries
a payment in Stripe's test mode before selling.

## Story 4: post the sale on Facebook and Nextdoor (b6d0dde7422b)

Added by the owner, 2026-12-25. Built before story 3 runs. It offers the same two
options as posting a job in Sprint 988, and it is one part: Sprint 988 reuses the
recipe format, the sheet and the approval step, and adds its own sites.

- **Open sheet**, for every site: text and photos ready to copy, cut to the
  site's limits. Where the site has an official share page, the sheet also has a
  button that opens it, filled in as far as the site allows.
- **Post for me**, only through a site's official integration and only when the owner has access to it.

| Place | Open sheet | Post for me |
|---|---|---|
| Facebook Marketplace | yes, one sheet per item | no; no official route for private sellers was found |
| Facebook groups | yes | no; Meta ended that access in April 2024 |
| Facebook profile | yes, with Facebook's share page when the owner has a Meta app id | no |
| Facebook Page | yes | yes, with the owner's own Page and Meta app |
| Nextdoor, the sale as a whole | yes, with Nextdoor's share page and the text filled in | only if Nextdoor has approved the owner's access; its API is a closed beta |
| Nextdoor, For Sale and Free, one item | yes | same |

The first version builds Post for me for a Facebook Page only. The Nextdoor
recipe records its official route as "needs approval" and shows no button.

Contract first. Cases:

1. Only the owner sees the posting options. A helper, a buyer and a stranger do not.
2. The owner posts the whole sale or one item; both come from the catalog, with nothing typed again.
3. Open sheet works for every recipe and needs no account or key.
4. Post for me shows only when the recipe names an official route and the owner has connected it.
5. Nothing is sent before the owner approves the exact text, photos and place; a changed text needs a new approval.
6. A retry posts once. After a timeout, bashy checks for the post before it sends again.
7. When posting fails, the sheet still has everything and the error names the fix.
8. A post never contains the pickup address, phone, email or payment details. It links to the store page, and photos carry no location.
9. A sold or reserved item cannot be newly posted. The page behind an old link says it is sold.
10. The store records where the owner posted. When an item sells, Today lists those posts so the owner's agent can prepare the update.
11. An agent adds a made-up site from its form alone, with no code change in bashy.
12. No recipe may drive a site with a browser or an unofficial route.
13. Access tokens stay in the secret store, are never printed or logged, and can be disconnected.

## Prior art and pitfalls

Read 2026-12-25: Stripe docs for creating and customizing Payment Links and
payment method support; PayPal, Square and PNC (Zelle) product pages.

- Stripe Payment Links have a payment limit, an address form, shipping rates and a closed message.
- Stripe does not list the US among the countries whose accounts can take PayPal, so PayPal is its own link.
- Pitfalls: marking an item sold from the return page, sending twice on retry,
  a key with full rights, and photos that reveal a home address.
- Facebook (read): Terms 3.2 bar automated access to or collection of data without permission. The [v19 changelog](https://developers.facebook.com/docs/graph-api/changelog/version19.0/) ended the Groups API on 2024-04-22 (seen in a search). The [Share dialog](https://developers.facebook.com/docs/sharing/reference/share-dialog) needs an app id and takes a link and a hashtag, not a text. A [Page post](https://developers.facebook.com/docs/pages-api/posts) needs `pages_manage_posts` and related permissions; an app used only by people with a role on it needs [no App Review](https://developers.facebook.com/docs/graph-api/overview/access-levels).
- Facebook Marketplace: that private sellers have no posting API comes from third-party pages only.
- Nextdoor (read): the [share page](https://developer.nextdoor.com/reference/share-plugin) fills in up to 3500 encoded characters. Its [API](https://developer.nextdoor.com/reference/sharing-availability) is a closed beta with an application.
- Nextdoor rules (seen in a search): single items belong in For Sale and Free, and a one-off local event may go in the main feed. It advises against giving an address, phone or email in item posts.
- Open: whether a Page post made by a Meta app that is not yet live is visible to the public. The README tells the owner to check their first post while signed out.
- Taken: hosted payment pages. Not taken: wallet buttons in our own page, a cart, any card form,
  tools that post through a person's signed-in browser.

## Not in this sprint

Instagram, X, Craigslist and other sites (the skill can add their sheets), paid ads,
reading replies or messages from the sites.
Food, a marketplace, delivery booking, tax handling, PayPal or Square scripts.

## Checks and the way back

Stand-ins for every case; no real account is needed to close.
The store's contract judge, E1 to E11, E13 and E14 run in the builder's clone. Way back: deactivate the
link and the store is cash only. No release and no deploy in this sprint.
