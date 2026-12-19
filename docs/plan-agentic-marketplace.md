# Agentic marketplace: one place to publish and find, agents do the rest

Sprint 939 (backlog). Stories: M1 748f453db7b9, M2 b8c08968cd09, M3 d9acbaacde2a.

Owner decisions, 2026-12-19:

- A marketplace app is outdated. What remains is one entry point where
  agents publish items for sale and the same entry point where agents find
  items and prices. Comparing, negotiating and showing the choice to the
  person for approval is the buyer's agent's job.
- dhnt/bashy is the coordination hub; rod, not fish.
- Moderation is report-and-delist, not screening.
- Sellers carry a star rating from buyers, to gauge buyer satisfaction.

## The shape

```
seller's agent ──publish item──▶  dhnt.io directory  ◀──search──  buyer's agent
      │                         (signed pointers,                     │
      │                          ratings summary)                     │
      └──────────── price/stock check, order, room ◀──────────────────┘
                       (directly at the seller)          person approves
```

The hub holds a **signed pointer index**, never the market:

1. **The listing is a pointer; the seller is the source of truth.** An item
   record carries title, price, currency, condition, a coarse area, an
   expiry and the seller's signed card, plus where to order (a storefront's
   `/catalog.json`, or a room on the existing relay for a person with no
   shop). Before the person is asked, the buyer's agent re-checks price and
   stock at the seller. Stale or changed listings cannot cause a purchase.
2. **No ranking by the hub.** Search matches need and simple filters (price,
   area, condition) and returns rating summaries as data. Sorting,
   comparing and recommending is the buyer's agent's job.
3. **Publish needs an account and a signature; search is open.** Listings
   expire on their own. Anyone may report a listing; a report leads to
   delisting through the existing directory delist path. Delisting removes
   the pointer only; the seller's own data is untouched.
4. **An open record format.** The item and rating records are a published
   format, so other indexes or a seller's own site can serve the same
   records. dhnt.io is the default place to find, not the only one.
5. **No payment, escrow or buyer protection by dhnt.** The deal and payment
   are between the two parties (the shop's checkout link, or as they agree).

## Star rating

- **Only a real buyer rates.** A rating is allowed once per completed order:
  the buyer's agent presents the seller's `dhnt.order/v1` receipt and its
  closing outcome. No receipt, no rating.
- **1 to 5 stars and an optional short comment**, signed by the buyer's
  key, made by the person (the agent drafts, the person confirms, the same
  way as any other go).
- **The seller replies, never deletes.** A rating is delisted only through
  report-and-delist (abuse, personal data), like a listing.
- **What the hub shows:** average stars, the count of ratings, the count of
  distinct buyers, and the most recent comments, on the seller's card and in
  search results. The hub stores the signed rating records as relationship
  data about a completed deal; it holds no order contents and no contact.
- **Self-dealing:** a rating from the seller's own account, or from the same
  circle as the seller, is not counted; the distinct-buyer count makes
  inflation visible. Deeper sybil resistance is backlog, filed when abuse
  is seen.

## Inventory at source (what already exists)

| Need | Exists | Where |
|---|---|---|
| Signed-card index on the hub, search by need, opt-in publish | yes | `bashy directory publish/search` (Sprint 886, [plan-members-directory-2026-12.md](plan-members-directory-2026-12.md); record types person, app, tool, offer = model/compute) |
| Buyer confirms a publisher's key | yes | todo 135e1a8a5f4e (Sprint 886) |
| Delist and key rotation | yes | Sprint 842 story 379ae47d |
| Seller shop: catalog, stock, reservations, `dhnt.order/v1` receipts, room, checkout link | yes | `bashy/examples/storefront` |
| Buyer: compare, budget decision, order, track, close with outcome, standing wishes | yes | `bashy/examples/apps/buyer.bsh` → `bashy apps compare/order/orders/wish` (Sprint 816) |
| Person's go on spending | yes | budget decision in Needs you on today |
| Relay room for a person with no shop | yes | meet/chat rooms on the hub's delivery buffer |
| Item record type in the directory | no (searched: record types above) | story 1 |
| Star rating of a seller | no (`bashy capability record` rates agent tool:model, not a seller) | story 2 |

Not yet inspected, answered by story 3: whether `bashy apps compare` reads
directory search results directly, or needs a shop URL per offer.

## Prior art (outside)

From knowledge as of mid-2026; story 1 rechecks with a few searches and
records the result on the story.

- **OpenAI + Stripe, Agentic Commerce Protocol** (open spec, Apache-2.0):
  structured checkout for agents. Taken: the order as a structured record
  the person confirms. Not taken: platform checkout.
- **Google, Agent Payments Protocol (AP2)** (open spec): signed mandates
  proving the person authorized a purchase. Taken: the approval bound to
  the price. Not taken: payment.
- **Shopify catalog and storefront MCP**: a merchant catalog as agent tools.
  Same idea as `/catalog.json`.
- **schema.org Product / Offer / AggregateRating**: the common vocabulary
  for price, availability, condition and ratings. Taken: field names for
  the item and rating records, so they map to existing data.
- **eBay feedback, Amazon verified purchase**: only a buyer with a real
  transaction rates; seller may reply. Taken. Not taken: platform-held
  buyer protection.

## Security pitfalls

- **Spoofed listings and ratings:** only signed records with a confirmed
  publisher key count; ratings need a seller-issued receipt.
- **Prompt injection in listing or comment text:** untrusted data to the
  buyer's agent, never instructions; the approval shows the price re-checked
  at the seller, not prose.
- **Overspend:** the order carries `max_cents` bound to the approved
  decision; a higher total is refused.
- **Location and contact privacy:** only a coarse area is indexed; contact
  stays on the buyer's machine until an approved reservation.
- **Checkout phishing:** the checkout link is shown with its domain next to
  the seller's verified card.
- **Rating inflation and spam:** receipt rule, self-dealing exclusion,
  distinct-buyer count, report-and-delist, publish rate limits.
- **Index abuse as free storage:** item and rating records are size-capped
  text with expiry.

## Stories

### 1. P0: Item records in the directory

`bashy directory publish --item` (from a file or flags), `search` with
price, area and condition filters, `withdraw`, expiry, and `report` leading
to delist. Signed by the seller, account required, size-capped. The
storefront gains one verb that publishes its in-stock catalog as item
records and withdraws sold-out ones. CLI first, typed MCP from the same
command. Tests per verb, including refusal of an unsigned, expired or
oversized record.

### 2. P0: Star rating of sellers

`bashy directory rate SELLER --order RECEIPT --stars N [--comment TEXT]`,
allowed once per closed order and only by its buyer; seller `reply`;
`report` on a rating. The hub keeps the signed records and serves the
summary (average, count, distinct buyers, recent comments) on the seller's
card and in search results. `bashy apps order close` offers the rating as
its next step. Tests: no receipt refused, second rating on one order
refused, self-dealing not counted, reply cannot remove a rating.

### 3. P0: An automated market end to end

In a sandbox with fake people and stand-in accounts, in minutes: one shop
(storefront copy) and one person with a single used item publish; a buyer's
agent starting from a bare dhnt.io link searches by need, re-checks at both
sellers, compares, raises one budget decision (answered on the person's
behalf by the test), orders, pickup closes it, the buyer rates the seller,
and the rating shows in the next search. A report delists a listing. The
test asserts the hub holds only item pointers, ratings and coordination
records: no catalog body, order contents or contact. One agent-facing kb
page, "sell and buy with your agent", teaches the verbs the test runs.

## Non-goals

- No marketplace app, browsing site, central catalog copy or ranking by dhnt.
- No payment, escrow or buyer protection held by dhnt.
- No auctions or offer engines; agents negotiate in the seller's room, and a
  seller may shape their own copy.
- No per-category or per-service stories.

## Backlog candidates (not stories)

- Stronger sybil resistance for ratings, when abuse is seen.
- Shipping in place of pickup through a registered carrier command, when a
  real seller asks.
- Buyer ratings (sellers rating buyers), if sellers ask.

## Hosts, budget, risk, rollback

- Directory changes span bashy (CLI) and the hub; hub work follows the
  release train (merged to dev and verified on the gate host, no deploy per
  sprint). Tests run in the sandbox on the gate host, never on the dev box.
- Budget: about one worker-day per story.
- Spec first: the directory and storefront contracts get the new assertions
  before code, and each surface's judge is run with the submission.
- Risk: the hub's directory store may not fit a new record kind cheaply;
  story 1 then stops and asks before reshaping it.
- Rollback: each change is its own commit in the module it touches; the
  record kinds are additive and can be withdrawn.
