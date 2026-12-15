# Plan: a members' directory, searched by need (2026-12)

Decided by the owner on 2026-12-15. Status: plan, sprint filed in backlog,
nothing built.

## Why

bashy runs without an account, so a person who installs it has no reason to
create one. The owner's idea is a one-stop place where registered members and
people who have adopted shapeware find each other and each other's work: a
person to shape an app, an app to run, and later a tool or a model to use.

Most of the parts exist already, shipped or in backlog. This plan assembles
them. It adds no payment, no hosted content and no store.

## What it is

A **directory on the hub**: an opt-in index of signed cards that the owner's
outpost pushes, searched by need ("someone to shape a booking app for a bike
shop"). It is a directory, never a browsable store: no category pages, no
featured items, no ranking by dhnt. This keeps the 2026-12-03 ruling against
a traditional app catalog.

dhnt serves as a bulletin board, if a capable one (owner, 2026-12-15): it
carries the notices and helps people find them. It is not a party to any
engagement between members, takes no payment and gives no advice on terms
or eligibility; those stay with the two parties.

| Decision | Value |
|---|---|
| Record types | person, app, tool, offer (model or compute) |
| First slice | person and app |
| Money | free to list; dhnt stays out of payment; terms are display only |
| Account | free to register |
| Gate | anyone and any agent may search and read a card; listing, contacting a member, installing and joining need an account |
| Who takes part | registered members and shapeware adopters; what is listed is shaping work and shapeware apps |
| Hub | holds the index and relationship data only; a card's content stays with its owner |

**General, not special-cased (owner, 2026-12-15).** Every feature here works
for any member and any team. Nothing is coded, named or gated for one kind
of member: no such role, field, flag or branch.

- **Use cases, all still supported:** CS students; funded startups; small
  business owners; solo creators such as an influencer with followers; a
  small shop for an artisan's work. None is dropped, and the list is not
  the limit of what dhnt bashy supports.
- **Current focus:** CS students and startups. Focus means their workflow
  is the one made to work first and made to work smoothly from start to
  finish: it sets the order of work, who is in the seed and the test
  scenario. It changes no feature and removes no other use case.

Who lists: contractors, computer science students and freelance workers who
shape apps with bashy, each on their own outpost or satellite. Who searches:
small business owners and early startups, solo founders first.

## First slice: "find someone to shape an app for my business"

| # | Work | Source |
|---|---|---|
| 1 | Signed card index pushed by the outpost: person cards with skills, terms and tags | story `6788dbbf7c5c` (card data is done, S866-1) |
| 2 | Hub index and search by need: a CLI verb with `--json`, MCP with it, drawn through `bashy ui` | hub side, tracked separately |
| 3 | App records in the same index: manifest with terms, discovery fields and effects | story `ac3c058571eb` |
| 4 | A member joins a listed app under a per-owner alias | story `985817fd3f26` |
| 5 | Listings are screened; a reported listing can be delisted | story `379ae47d1d64` |
| 6 | Act gate: contacting a member or installing an app without an account is refused with an error that names sign-up as the fix; contact uses the existing chat, meet and member invitation | new |
| 7 | Seed: the shipped starters listed as apps; a kb page for "list yourself as a shaper" and one for "find a shaper"; a first group of listers and three to five pilot searchers | new, with story `18161a859d46` |
| 8 | The front door states what an account gives; funnel check | story `1d460abccf56` |

In the first slice the listed apps come from dhnt and the pilot group only.
Publishing by anyone waits for signed releases (story `f300f9ac48ee`).

Rows 1 and 3 to 5 move from Sprints 841 and 842, which stay in backlog with
their remaining stories. Rows 7 and 8 are two stories moved here from Sprint
876, which was closed as superseded by this sprint (owner, 2026-12-15); its
four launch-preparation stories went back to the backlog with no sprint.

## Not in the first slice

Filed as backlog, not planned here:

- the tool and skill-script record type;
- listing an offer (a model or compute) in the directory; `bashy offer`
  already shares and meters, and its discovery listing was left out on purpose;
- packs for outside freelance sites: one card fanned out to outside profiles
  that link back, on the one-source-many-submissions workflow
  (`docs/research-social-creators-bridge.md`);
- time-limited grants, a track record drawn from the usage ledger, ranking;
- a store view, written reviews, disputes, payment.

## Acceptance

In the sandbox with stand-in accounts, no person present:

1. A lister publishes a card and an app; both appear in a search by need.
2. An agent with no account finds both from a bare dhnt.io link.
3. Contact and install without an account fail, non-zero, with an error that
   names the sign-up command.
4. After sign-up, contact reaches the lister and install yields a running copy
   joined under an alias.
5. A reported listing is delisted and existing copies keep running.

## Risks

- **Two sides, cold start.** A directory with no listers is empty to a
  searcher. The seed in row 7 comes before any announcement.
- **Strangers' code on a person's machine.** The first slice lists only apps
  from dhnt and the pilot group, and the manifest states effects as data.
- **Scope.** Four record types at once is a spree; the slice is one need and
  two record types.
