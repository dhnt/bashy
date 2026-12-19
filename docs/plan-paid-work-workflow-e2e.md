# Plan: paid work — the contracting workflow end to end (Sprint 926)

Owner request and decisions 2026-12-17. Card: sprint 926.


## Sprint 934 · Developer contracting

Use the existing `niwota.info/page` personal page for the developer’s public
profile, skills and selected work. Use the existing circle and team space
for restricted material. Resolve links through the product. Keep the
developer’s GitHub identity separate from permission to access a repository.

Direct requests and Freelancer.com bids have different entry points. Both
use the same dhnt.io workflow for the work itself. Discovery and a draft can
precede sign-up. Before committing, check that the venue permits the required
workflow. Keep Freelancer communication and payment on Freelancer. This
supersedes the earlier instruction to put a team link in the job posting.

Before work starts, verify that the customer and selected contractor each
have a dhnt.io account and belong to the work circle. Bind the engagement to one paid sprint.
Agree on the shapeware specification, stories, deadline and owner-run checks.
Resume onboarding against the same award if an account is missing. The
contractor submits the revision through the sprint. The owner verifies it
against the agreed checks and records acceptance before payment.

## Context
The owner wants to offer dhnt/bashy feature work (Sprint 920 stories) to paid outside contractors. That means validating the whole A/O/C workflow end to end before the first real job:
- the owner sets a budget;
- a circle and team space are set up;
- the job is posted on a contracting site;
- candidates are screened and invited;
- the contractor shapes the app;
- the owner approves;
- the contractor is paid.

Most parts exist and are proven by the **Riverside Bikes starter gate** (`bashy/tests/starter-gate-e2e`). Its `members_test.go` journey covers card set, `directory publish/search`, sign-up, `chat send`, `meet shape claim`, `team setup`, and `shape wish/verify/approve`. Its recipe-aoc runs owner, admin and contractor against the price-import contract on a fake hub, a fake git host and a controlled model.

This sprint **validates the full flow there and fixes only what blocks it**. The new features are the ones the owner noted:
- the budget/ledger (A14, minimal, pulled from Sprint 919);
- a contracting-site connector (Freelancer.com, client side of B4);
- a payment connector (PayPal payouts).

Payment is **venue-dependent**. Where the contract was signed and negotiated decides who pays:
- **Freelancer:** a milestone released on Freelancer.
- **dhnt directory / in-app:** a PayPal payout from the app owner's own account.
- **Elsewhere:** the owner confirms that it was paid.

In every case dhnt records the payment and never holds money.

Owner answers (2026-12-17):
- the shape route for claim and delivery;
- Freelancer milestones plus PayPal;
- A14 pulled into this sprint;
- a new sprint card.

## Assumption: agents do every step, with no manual step
The owner, contractor and admin each work through their own vendor assistant, which runs bashy. No person types a command, clicks or copy-pastes. A person only answers go/no-go and money approvals, through `bashy approve`/Needs-you.

In the e2e, those answers come from the configured delegate agent (the existing `bashy approve delegate` + genie pattern in the Riverside gate). No step may need a person present.

## One runbook skill-script for the whole workflow (CRUD)
`bashy/examples/paid-work/paid-work.bsh` is a Bash# skill-script with an embedded skill guide, `--json`, `--dry-run` and `--contract`, listed in `examples/catalog.yaml`. It is modelled on `examples/team-space/team-space.bsh`, which composes existing verbs. It is the one entry point every persona's agent calls, and it adds no logic of its own beyond composing the commands below.

| Persona | Verbs |
|---|---|
| Owner | `job create` (sprint budget + weights + circle/team space + summary), `job show`/`job list`, `job update` (range, weights, summary, re-post), `job delete` (withdraw the post, retire the circle), `job post --venue freelancer\|directory`, `job bids`, `job screen` (opens the candidate room), `job award BID` (bid accept + invite to the work circle), `job approve STORY` (shape approve + sprint accept), `job pay STORY` (dispatch by venue) |
| Contractor | `work find`, `work accept INVITE`, `work claim STORY`, `work submit STORY`, `work status`, `work claim-pay STORY` |
| Admin | `job show`, `review STORY` (wishes and comments only) |

Every error names the next command to run. A kb page, `bashy/kb/defaults/pages/run-paid-work.md`, points agents at the script so that one bare link is enough.

## The workflow and what each step uses

Status key: **exists** = reuse it; **gap** = build or fix it.

| # | Step | Command (reuse unless marked gap) |
|---|---|---|
| 1 | Owner sets a budget range on the sprint and a weight per story (default equal shares; a percentage override per story) | **gap (A14)**: `sprint budget set N --min --max` and `sprint budget weight N STORY PERCENT`. The values are stored in the card JSON and in a story frontmatter key (`issue.Extra` already round-trips unknown keys, `yoke/pkg/issue/issue.go:379`). The card shows range, accepted bid, committed, paid and remaining. |
| 2 | Owner creates the circle and team space with a summary | **exists**: `team-space.bsh setup` (`bashy/examples/team-space/`), `profile card set --group TEAM bio=…`. The team link `niwota.info/teamspace/<id>/<group>` is the job's reference. |
| 3 | Owner posts the job on Freelancer.com with the team link and the budget range | **gap**: new `bashy/examples/freelancer/freelancer.bsh` with verbs `post`, `bids`, `award`, `milestone create/release`, `status`. Each write is one `approve request --risk money`, keyed on the sha256 of the payload. The same job is also listed in the dhnt directory (`directory publish`; a `kind: job` listing is the one small gap there, if a card offer cannot carry it). |
| 4 | Owner reads bids, screens candidates in a room, awards one, invites the winner | **exists**: `meet open --circle candidate`, `meet invite`, `meet ask`, `member invite EMAIL --circle work-apps`, `member accept`. **gap (A14)**: `sprint budget bid N --by NAME --amount --venue V` (refused outside the range) computes each story's price as accepted bid × weight. The award goes through the Freelancer connector. |
| 5 | Contractor picks a story and shapes the app | **exists**: `shape scope set shape --app riverside --circle work-apps`, `meet shape claim`, `shape wish/verify`, `shape submit APP REV --story ID`. **small gap**: `shape submit --story` sets the story's assignee and claims it, so the card shows the story as committed. |
| 6 | Owner approves the new version | **exists**: `shape approve` (owner-only, after verify), then `sprint accept`. |
| 7 | Contractor is paid, per venue | **gap (A14)**: `sprint budget claim N STORY --as NAME` is refused before acceptance. The owner then pays through the venue: `freelancer milestone release` or the PayPal `payouts send`, both approval-gated, each with an idempotency key; elsewhere the owner records it; `sprint budget paid N STORY --venue V --ref R` records each payment once. Each payment writes one ledger record: who, app, story, price, accepted_at, paid_at, venue, venue_ref. No amount goes into committed files when the sprint is private. |

## Stories, in order (new sprint card; KISS)

1. **S0 Contract first** (`bashy/shapeware/paid-work/CONTRACT.md` + `dag.md`). One assertion per A14 rule and per venue payout case:
   - a claim before approval is refused;
   - a bid outside the range is refused;
   - no double payment;
   - no amount in committed files when the sprint is private;
   - prices never exceed the bid;
   - a story with no weight is not paid.
2. **S1 A14 minimal (moved from 919)**: budget, weight, bid accept, payout claim/confirm and the ledger, in yoke `pkg/weave` next to `weave_story_claim.go`. The ledger is a JSON-lines file under the sprint store, not the usage ledger: `usageledger` rows are hourly aggregates. `--json` on every verb.
3. **S2 Freelancer connector (B4 client side)**:
   - Structure copied from `examples/club-notify/club-notify.bsh`.
   - Approval copied from `shoppingApproval`/`shoppingPlace` in `examples/apps/apps.bsh` (~4819).
   - Token from `bashy secret`; registered via a `register.sh` like `examples/google/register.sh`; entry in `catalog.yaml`.
   - Test copied from `TestPickupRequiresReviewedBudget` (`examples/apps/testdata/engine_test.go:1931`) against an `httptest` fake of the project, bid, award and milestone endpoints.
   - Endpoint shapes are confirmed at the source by B0 before the real use.
4. **S3 PayPal payout connector**: the same skeleton, implementing todo S892.2 (04b3c7fccbb7) for payouts only (token exchange plus `payouts send` with a `sender_batch_id` equal to the approval digest). Fake provider in its test.
5. **S3b Runbook `paid-work.bsh` + kb page** (above): CRUD over the steps, composing S1 to S3 and the existing verbs. It has unit tests against the fake hub and the two fake sites.
5a. **S4 Glue fixes found by the e2e**: `shape submit --story` claims the story; a job-kind listing in the directory if needed; the invitation points at the contributor page (A12 link). Only what the run shows is missing, each with its root cause recorded.
6. **S5 The e2e recipe `recipe-paid-work`** in `bashy/tests/starter-gate-e2e`:
   - It extends the members journey and recipe-aoc on Riverside Bikes; steps 1–7 above are named subtests. Each persona's agent stand-in, seated through the existing director/harness, calls only `paid-work.bsh`. Approvals are answered by the delegate agent. The run fails if any step needs a person.
   - Personas: O = owner; C = contractor with an outpost; A = admin; plus one losing bidder.
   - It runs the fake Freelancer and fake PayPal servers on loopback.
   - Two legs: Freelancer venue and directory/in-app venue.
   - Negatives: claim before approval, bid outside range, payout without approval, replayed payout, private amounts kept out of git.
   - One single-person, single-tool leg (personas, not people).
7. **S6 A12 contributor page link check**: only the pointer that the invitation carries (the page itself stays in 919).

Out of scope: Upwork/Fiverr, the split/contest option (§14), Stripe, the Sprint 923 bashy:// bridge, real money, and real accounts.

## Process
- Per umbrella CLAUDE.md:
  - fetch and bump to heads (`bashy mod drift`, `bashy mod sync`);
  - check `bashy claim list` / `bashy weave list` / `bashy inbox`;
  - record a prior-art note on S1 to S3 (Freelancer/Upwork budget-range and milestone-release model, PayPal Payouts idempotency, pitfalls: double payment, approval reuse, amount leaks);
  - commit with trailers.
- Create the card with `bashy sprint add`. Link A14 by moving it (`todo edit 03d5ebbe --sprint NEW`). Link the B4 client side as a reference from 920. Save this plan as `docs/plan-paid-work-workflow-e2e.md` with entries in `docs/INDEX.md` and `docs/README.md`.
- Never podman on the dev box: the container lane runs on the Linux gate host under a claim.

## Verification
- Unit: `go test ./pkg/weave/...` (yoke) for the budget, bid, payout and ledger verbs. Connector tests use `go test` in `examples/freelancer` and `examples/paypal`, proving that dry-run and pending approval make zero HTTP calls and two approved runs make exactly one write.
- Contract judge: `bashy dag -f shapeware/paid-work/dag.md test` passes.
- E2E preflight: `bashy dag -f tests/starter-gate-e2e/dag.md native` on the dev box, with `STARTER_GATE_EVIDENCE` set.
- Acceptance: the seated container run of `recipe-paid-work` on the gate host, with every named step PASS, every negative failing as intended, and the existing riverside rows still green by name.
- Agent-identity judge, if `pkg/principal` or the front door is touched.
- Smoke through the installed `bashy` after the pin bump.

## As built (2026-12-17)

- A14: yoke `pkg/weave/sprint_budget.go`, `bashy sprint budget show|set|weight|bid|claim|paid|ledger` (yoke e56bee25). Amounts are kept only in the host-local card and `payments/SPRINT.jsonl` beside the board, so privacy needs no switch.
- Contract: `bashy/shapeware/paid-work` (A-01 to A-10).
- Connectors: `bashy/examples/freelancer`, `bashy/examples/paypal`. Both use the `apps order` approval pattern: one money-risk needs request per exact item, plus a sent receipt. PayPal also uses the digest as `sender_batch_id`.
- Runbook: `bashy/examples/paid-work/paid-work.bsh`, with kb page `run-paid-work`.
- S4: yoke 75bc9128. `shape submit --story` claims the story.
- S5: the e2e recipe, open at the time of writing.
