# Agentic marketplace: one place to publish and find, agents do the rest

Sprint 939 (backlog). Stories: M1 748f453db7b9, M2 b8c08968cd09, M3 d9acbaacde2a.

**MVP scope, triaged 2026-12-23.** Sprint 939 builds only item records
(publish, search, withdraw, expiry; M1) and one automated run on fakes (M3).
Star ratings and the feedback question (M2), the seller entry and publishing a
whole catalog are backlog. The stories hold the exact scope; the rest of this
plan is the direction, not the sprint.

Owner decisions, 2026-12-19:

- A marketplace app is outdated. What remains is one entry point where
  agents publish items for sale and the same entry point where agents find
  items and prices. Comparing, negotiating and showing the choice to the
  person for approval is the buyer's agent's job.
- dhnt/bashy is the coordination hub; rod, not fish.
- Moderation is report-and-delist, not screening.
- Sellers carry a star rating from buyers, to gauge buyer satisfaction.
- The rating is a feedback question from dhnt.io to the buyer after a deal,
  and its result is listed alongside the seller's listings.
- dhnt.io keeps one data entry per seller to manage the seller's items.
- Buyer and seller relate like subscriber and influencer: a follow-style
  relation, not circle membership.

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

## The seller entry

dhnt.io keeps one entry per seller, managed by the hub, published like a
creator's home (Sprint 841):

- the seller's signed card and identity reference;
- the seller's listings (item pointers) with their status: active,
  withdrawn, expired or delisted;
- reports received and delist history;
- the rating summary and the feedback answers.

The seller reads their whole entry; anyone sees the summary next to each
listing. All of it is relationship and coordination data: no catalog body,
order contents or contact.

## Buyer and seller: a follow-style relation, not a circle

Sprint 813 decided that subscribers follow a public profile and signed feed,
and that circle membership stays for a small inner circle. Membership is
built for small groups (an unpaged member list capped at 1 MiB, about a
hundred seats per room, an invitation per member), and a circle shares one
store that every member can read. A seller's buyers must not read each
other. So a deal uses the subscriber pattern:

| Creator pattern (exists) | Marketplace use |
|---|---|
| Creator's home, card and signed feed | The seller entry |
| Follower edge, no invitation | A buyer-seller edge, recorded when a deal closes, carrying the receipt id and an expiry |
| Requests reach the creator's Today | Questions to the seller reach the seller's Today |
| New works reach the follower's day through their agent | The pending feedback question reaches the buyer's Needs you through their agent |

## Star rating by a feedback question

- **A closed deal opens one question.** When an order made from a listing
  closes, the closing side (buyer's agent or seller's) reports "deal closed:
  listing, receipt id, seller signature" to the hub. The hub records the
  buyer-seller edge and one pending question for that receipt: "How was
  your purchase from SELLER? 1 to 5 stars, optional comment." It keeps the
  receipt id and seller signature, never the order contents.
- **Pull, not push.** The buyer's agent picks the pending question up on the
  edge the way a follower's agent picks up a feed, and puts it in Needs you.
  The hub never pushes into a member's list. A phone-only buyer with a
  vendor assistant gets it the same way.
- **The person answers.** The agent may draft; the buyer confirms. The
  answer is signed by the buyer and stored in the seller entry. One question
  per receipt; a second answer is refused. A buyer may turn feedback
  questions off.
- **The seller replies, never deletes.** An answer is removed only through
  report-and-delist (abuse, personal data).
- **What is shown:** average stars, the count of ratings, the count of
  distinct buyers, and recent comments, next to the seller's listings and
  in search results.
- **Self-dealing:** an answer from the seller's own account or the seller's
  circle is not counted; the distinct-buyer count makes inflation visible.
  Deeper sybil resistance is backlog.
- **Stated plainly:** the hub learns that a deal happened (which listing,
  when, between whom). That is relationship data, allowed under the thin
  hub rule; it never learns what was in the order.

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
| Seller entry managed by the hub | no | story 1 |
| Star rating of a seller | no (`bashy capability record` rates agent tool:model, not a seller) | story 2 |
| Follow edge and signed feed picked up by an agent | yes | Sprint 841 follower rungs, `bashy feed follow/fetch` |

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

### 1. P0: Item records and the seller entry

`bashy directory publish --item` (from a file or flags), `search` with
price, area and condition filters, `withdraw`, expiry, and `report` leading
to the existing delist path. Signed by the seller, account required,
size-capped. The hub keeps one seller entry (card, listings with status,
reports and delists, rating summary) and publishes it like a creator's home.
The storefront gains one verb that publishes its in-stock catalog as item
records and withdraws sold-out ones. Directory and storefront contracts
first. Tests per verb, including refusal of an unsigned, expired or
oversized record.

### 2. P0: Feedback question after a deal, rating on the seller entry

Closing an order from a listing (`bashy apps order close`, `bashy storefront
close`) reports the deal to the hub with the receipt id and seller
signature. The hub records a buyer-seller edge and one pending feedback
question. The buyer's agent picks it up through the follow route into Needs
you; the buyer confirms 1 to 5 stars and an optional comment; the signed
answer lands in the seller entry and its summary. Seller `reply`, `report`
on an answer, buyer opt-out. No circle membership. Tests: no receipt, no
question; one answer per receipt; self-dealing not counted; reply cannot
remove an answer; one buyer cannot read another buyer's question or edge.

### 3. P0: An automated market end to end

In a sandbox with fake people and stand-in accounts, in minutes: one shop
(storefront copy) and one person with a single used item publish; a buyer's
agent starting from a bare dhnt.io link searches by need, re-checks at both
sellers, compares, raises one budget decision (answered on the person's
behalf by the test), orders, and pickup closes it. The feedback question
appears in the buyer's Today, the buyer answers, and the rating shows in the
next search. A report delists a listing. The test asserts the hub holds
only the seller entry, item pointers, edges and answers: no catalog body,
order contents or contact, and that a second buyer sees neither the first
buyer's edge nor question. One agent-facing kb page, "sell and buy with
your agent", teaches the verbs the test runs.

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
