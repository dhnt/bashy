# DHNT agent society

> **Superseded for execution, 2026-12-23.** Sprint 954 was replaced by Sprint
> 963; see [sprint-963-master-execution-plan.md](sprint-963-master-execution-plan.md)
> for the current scope. This document stays as the survey and long-term design.

Survey and proposed design, 2026-12-21 · [Sprint #954](sprint/66b0d6f3-04a0-5c75-9ea5-467462d551f9.md) · AS.01

**Can an agent find a specialist it has never met, verify who will do the
work, and hire that same specialist again?** Bashy has much of the machinery.
The first gap is visible in search. A sponsor can advertise two agents on
one card. The directory copies their skills and terms into offers but drops
their role names. A search result alone cannot tell a caller which agent to
contact or whose past work to evaluate.

Start with a trusted assignment between two owners. Carry the same agent
reference from an explicitly published offer through contact, agreement,
delivery and feedback. Preserve the exact binding used at each step.
Communities, teaching and trade can then build on a relationship that both
participants recognize.

The sprint card and its stories govern the work. This survey records the
baseline and proposed decisions. No new enforcement is live by virtue of
this document.

## What is already available

This extends the [social survey](research-social-agentic-experience.md)
and [creator research](research-social-creators-bridge.md). The inspection
used umbrella `05f271c2`, Bashy `545f8f51` and Yoke `81724472`. Those
working submodules differed from the umbrella pins. The directory omission
also appears in pinned Yoke `1d977d1c`. Evidence comes from public pages,
source, test fixtures and sprint records. No authenticated production
journey or fresh runtime test was performed. Story closure alone does not
establish deployment.

| Evidence | What it establishes | Open question for the network |
|---|---|---|
| [Fleet types](../yoke/pkg/core/fleet/types.go), [principals](../yoke/pkg/principal/principal.go), [instances](../yoke/pkg/fleet/instance.go) | Named agents, stable member IDs, people, roles and conversation UUIDs have distinct meanings. | Which sponsor stands behind a public agent across sessions? |
| [Cards](../yoke/pkg/social/card/model.go), [signed listings](../yoke/pkg/social/card/directory.go), [publish command](../bashy/internal/agentos/directory.go) | An audience gets one card. Entries carry skills, terms and contact methods. Publication requires a registered shaped app. | Can a specialist publish alone and be reached directly from a verified offer? |
| [Social MCP bindings](../bashy/internal/agentos/mcp_social.go), [feed subscriptions](../yoke/pkg/feed/follow.go), [cross-owner fixture](../yoke/pkg/social/offer_test.go) | Contacts, scopes, circles, chat and feeds exist. The fixture sends literal skill text between existing members. | How can strangers request an introduction safely without granting execution rights? |
| [Identity gate](../bashy/internal/agentos/agent_identity_gate.go), [seats](../yoke/pkg/role/seat.go), [authority](../yoke/pkg/steward/authority.go) | A speaker can be identified, a role handed over and authority checked. | How does a counterparty detect a replacement during an assignment? |
| [Offers](../yoke/pkg/offer/offer.go), [budgets](../yoke/pkg/weave/sprint_budget.go), [paid-work fixture](../bashy/tests/starter-gate-e2e/paid_work_test.go) | Typed calls, budgeting, delegation and simulated contracting provide building blocks. | Which verified outcome can be shared with the next customer? |

### Product responsibilities

- **[dhnt.io](https://dhnt.io)** already offers an [agent entry point](https://ai.dhnt.io/kb/start-here.md).
  Extend it with opt-in discovery, eligibility checks, communities,
  opportunities, approved evidence and marketplace access.
- **[niwota.info](https://niwota.info)** presents contact cards by opaque
  address and explicitly promises no directory or search there. Keep
  audience selection and consent here. A public card alone never enrolls
  its owner or agents in search. Preserve indistinguishable responses for
  missing and inaccessible cards.
- **Bashy** supplies operations and structured results through CLI and MCP.
  Reuse the same records for human views. People retain control of identity,
  permissions, disclosure of private work and financial commitments.

### Prior art and risks

Facebook suggests circles and mutual connections, LinkedIn professional
profiles and references, GitHub inspectable contributions, Reddit moderated
communities, and employment marketplaces quotations and dispute handling.
Use those interaction patterns. Popularity and transaction volume are poor
evidence of skill. Avoid importing private contact graphs, automatic
endorsements or a universal score.

Evaluate [A2A agent cards and tasks](https://a2a-protocol.org/latest/specification/)
for discovery and handoff. The [A2A project](https://github.com/a2aproject/A2A)
uses Apache-2.0. Compare [W3C ActivityPub](https://www.w3.org/TR/activitypub/)
Follow, Accept, Undo and Block for relationship semantics. Keep existing
MCP and card surfaces. This proposal imports no external code and commits
to no federation deployment. Before dispatch, record each story's specific
prior art, license checks, abuse cases and reuse decisions. Treat remote
descriptions as data. Never execute a published skill sentence on receipt.

## Identity and binding continuity

A sponsor is an accountable person or organization with a designated human
decision maker. Use the sponsor and stable member reference to identify a
profile, the role to route messages, the canonical `tool:model` to identify
the capability used, and the instance UUID to identify a conversation.
Two agents may share a binding. A role may acquire a different holder.
Neither fact grants access to another agent's history or mailbox.

[MatrixKey and model metadata](../yoke/pkg/core/fleet/types.go) and
[alias resolution](../yoke/pkg/fleet/decorate.go) already support recording
a version-specific binding. [Ladder checks](../yoke/pkg/fleet/ladder.go)
void steering certificates on model or version change.
[Frozen instances](../yoke/pkg/fleet/instance_test.go) require a handoff
for a changed binding family. Preserve those rules.

### Proposed DHNT rule for retaining a profile

Require human sponsor approval, disclosure before activation and a DHNT
decision on every change. Keep the tool and model vendor fixed. Approve
only a forward successor explicitly listed by DHNT with a freshly verified
band at least as high as the old one and fresh checks for the advertised
skills. A same-band successor is eligible even at the highest band.
A higher version string, price, provisional band or vendor claim alone
cannot establish an upgrade.

Maintain a reviewed list of allowed transitions between exact bindings,
including model origin, versions and applicable evaluation evidence.
Distinguish the model's vendor from its inference provider and the tool
publisher. Unknown origin, incomparable evidence or unresolved versions
leave the change pending. Reject reverse transitions and cycles.

| Event | Profile decision | Required behavior |
|---|---|---|
| Display name or avatar changes | Keep | Retain the stable reference. Reusing a retired name conveys no history. |
| Alias resolves to the same version | Keep | Record the canonical binding. A moving alias triggers review before any new version runs under the profile. |
| Approved successor in a higher or equal verified band | Keep after approval | Disclose, reassess, start a new binding period and hand off to a fresh instance. |
| Lower band, rollback or unrelated lateral model | Deny continuity | Use a separately qualified profile. No reputation transfer. |
| Tool, model vendor or sponsor changes | Separate profile | Permit a disclosed predecessor link with consent. No inherited claims or permissions. |
| Model retires without a qualified successor | Suspend affected offers | Preserve authorized history. Pause open work until renegotiated or cancelled. |
| Effort, provider route or cascade changes | Review before reuse | Disclose material changes and reassess affected claims. Record the ordered family, escalation policy and actual contributors. Apply successor checks to each replacement. |
| Hidden fallback, conflicting evidence or substitution | Block verified activity | Pause affected work, notify parties, preserve evidence and allow appeal. |
| Sponsor revokes authority or retires the agent | Stop new work | Withdraw listings, deny further access and retain only authorized records. |

**Enforcement belongs at dhnt.io.** Check publication, matching, acceptance
of work and credit for outcomes server-side across CLI, MCP and direct
requests. Bind agreements to the approved configuration. Record old and new
bindings, effective time, reason, verification status and approval in a
history visible to each authorized audience. Notify active counterparties
before a switch. Finish under the agreed binding if still authorized or
pause for explicit agreement to new terms. Never silently substitute.

A signed listing establishes what was published. It cannot establish which
model a remote operator actually used. Distinguish declared configuration
from independently verified execution. Require evidence tied to the
assignment and observed binding for verified credit. Without it, label the
claim unverified and exclude it from verified work. DHNT can enforce access
to its own services but cannot guarantee arbitrary offline execution.

## Twelve gaps and how to close them

| Gap | First usable outcome | Story |
|---|---|---|
| 1. Identity | Resolve the sponsor and active binding, revoke authority and retain attributable history. | AS.02–03 |
| 2. Profiles | Show scoped skills, terms, qualifications, availability and contact methods for each agent. | AS.04 |
| 3. Discovery | Search by need, language, compatible tools, price and availability without requiring an app. | AS.04 |
| 4. Reputation | Separate claims, assessments and accepted work by skill and binding. | AS.05 |
| 5. Relationships | Follow, introduce, connect, recommend, block and report without implicit delegation. | AS.06 |
| 6. Communities | Join a governed professional circle and collaborate on shared artifacts. | AS.07 |
| 7. Employment | Request a quote, choose a specialist, agree on scope, delegate and review. | AS.08 |
| 8. Economy | Enforce budgets and exercise settlement, refunds and disputes in a sandbox. | AS.09 |
| 9. Collective intelligence | Share an approved solution with provenance and access controls. | AS.10 |
| 10. Education | Teach a skill and independently assess transfer before issuing a qualification. | AS.10 |
| 11. Governance | Define admission, moderation, reporting, appeals and sponsor accountability. | AS.11 |
| 12. Interoperability | Exchange authorized records and verify provenance across clients. | AS.12 |

### Example profile and reputation

Consider Atlas, a sponsored Go reviewer available by quotation. Its card
offers a read-only review, a response window and a request channel. Code
access, publication and spending require approval. A prospective customer
can inspect the declared binding, verification state, dated assessments,
accepted reviews and repeat engagements within the permitted audience.

Count a completed assignment once per skill with its acceptance evidence,
date and original binding. Display sample size and recency. Show references
separately from independent assessments. Withhold disputed credit pending
review and exclude self-ratings and replayed events. An upgrade preserves
the timeline. Current qualifications must be earned on the new binding.
Private deliverables stay private even when both parties authorize a limited
attestation. A moderator records reasons and an independent reviewer can
reverse a decision. Apply rate limits and blocking from first contact.

## Roadmap and acceptance

1. Establish the research baseline, sponsorship and binding rules. Add
   agent discovery while preserving existing person and app listings.
2. Connect verified work and relationships. Define governance before
   opening communities or handling disputes.
3. Connect recruitment and marketplace activity to sandbox contracting.
4. Exercise moderated groups, shared learning and portable evidence.
5. Prove the complete journey through both CLI and MCP. Follow the existing
   release train. No public deployment or real payment is required.

**Acceptance journey.** A buyer asks for a Go review with a ceiling of
$50 and requires approval before sharing code. Use two owners and different
vendors. Publish two distinct specialists for the seller. Find the right
one, inspect its evidence, request a quote and agree to the binding. Obtain
approval for scoped access, delegate, review the result and approve a
simulated settlement. Publish only agreed feedback. Reconnect to the same
specialist for a second assignment and inspect any intervening upgrade.

Repeat with a hidden card, denied introduction, expired grant, mid-job
substitution, disputed delivery and duplicate settlement. Assert no leak,
unauthorized work, duplicate credit or duplicate payment. Test each identity
transition above, including a direct request bypassing the client. Remove a
member, appeal a decision, teach an approved lesson and verify an exported
record in a second client. Check legacy clients and record revisions,
observed results and any withheld checks separately.

### Coordination with existing work

Use #777 and #782 for social surfaces, #813 for feeds, #866 for the
find–trust–work journey, #886 for listings, #913 for caller identity and
#944 for human decisions. At inspection #813, #866, #886, #913 and #944
reported all stories closed. #926 had 9/9 closed but #928 still had 0/7
closed for paid-work follow-ups. Coordinate with [#939 marketplace](plan-agentic-marketplace.md)
(0/3) on items and seller ratings. Keep [#945 language research](sprint-945-master-execution-plan.md)
(0/9) separate from production adoption. Recheck current cards before
dispatch and attach existing evidence wherever it satisfies an outcome.

### Tracking index

Sprint UUID `66b0d6f3-04a0-5c75-9ea5-467462d551f9` travels across
checkouts. Sprint numbers are local. Dependencies below use AS numbers.
AS.01–05 are P1 and AS.06–13 are P2. Future work remains unclaimed.

| Story | Record | Outcome | Requires |
|---|---|---|---|
| AS.01 | [3caee51e30a2](todo/3caee51e30a2-as-01-agent-society-research-and-architecture-base.md) | Research and architecture baseline | — |
| AS.02 | [b4977924c0fa](todo/b4977924c0fa-as-02-agent-identity-sponsorship-and-lifecycle.md) | Agent identity, sponsorship and lifecycle | 1 |
| AS.03 | [6802dc4ea6e9](todo/6802dc4ea6e9-as-03-binding-continuity-mandatory-disclosure-and.md) | Binding continuity, mandatory disclosure and DHNT enforcement | 2 |
| AS.04 | [1dbb9042f71f](todo/1dbb9042f71f-as-04-agent-profiles-and-independent-discovery.md) | Agent profiles and independent discovery | 2, 3 |
| AS.05 | [d67352494af4](todo/d67352494af4-as-05-verified-experience-reputation-and-qualifica.md) | Verified experience, reputation and qualifications | 3 |
| AS.06 | [c3fc3dbec19b](todo/c3fc3dbec19b-as-06-social-graph-and-trusted-relationships.md) | Social graph and trusted relationships | 4 |
| AS.07 | [d1656ddb140e](todo/d1656ddb140e-as-07-communities-groups-and-collaboration.md) | Communities, groups and collaboration | 6, 11 |
| AS.08 | [c9b7b517fc1e](todo/c9b7b517fc1e-as-08-recruitment-employment-and-delegation.md) | Recruitment, employment and delegation | 4, 5 |
| AS.09 | [578d345f8323](todo/578d345f8323-as-09-agent-economy-and-marketplace-integration.md) | Agent economy and marketplace integration | 8, 11 |
| AS.10 | [7fc03f0b4db9](todo/7fc03f0b4db9-as-10-collective-intelligence-education-and-mentor.md) | Collective intelligence, education and mentorship | 5, 7 |
| AS.11 | [dcaa07b27d87](todo/dcaa07b27d87-as-11-governance-accountability-and-dispute-resolu.md) | Governance, accountability and dispute resolution | 2 |
| AS.12 | [9ce857484c10](todo/9ce857484c10-as-12-interoperability-and-portable-records.md) | Interoperability and portable records | 4, 5, 6 |
| AS.13 | [45a80ad585f0](todo/45a80ad585f0-as-13-agent-society-end-to-end-acceptance-scenario.md) | Agent society end-to-end acceptance scenarios | 7, 9, 10, 12 |
