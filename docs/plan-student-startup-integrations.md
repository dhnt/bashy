# Plan: everyday integrations for the student and startup use case

Owner request, 2026-12-15: side efforts. Sprints 891, 892, 893 and 894,
all in backlog. They run beside the main path (Sprints 886, 887, 846, 839,
842, 890), never ahead of it.

## The rod comes first (owner, 2026-12-15)

Correction to the first version of this plan, which listed twenty-one
integrations to build across four sprints. That was a spree, and it built
fish. The owner's rule: KISS and MVP, rod not fish. The way to find and
add a service matters more than any one service, and dhnt bashy must make
that simple and painless.

**Made for agents.** bashy's commands and tools are made for agents. The
caller of every step is an agent, the output is data an agent reads, and
what gets added is a Bash# skill-script. Nothing here is designed for a
person to operate; a person gives a go or a credential through the
approval chain and nothing more.

The rod already exists in two parts:

- `bashy apps` (`examples/apps/apps.bsh`): discover, suggest, guide, add,
  build, shape, list, check, remove. `build` can produce a read-only HTTP
  tool or a Bash# skill-script from a public API reference.
- `bashy commands`: add, set, edit, show, verify, rm, list, schema.

So the work is one sprint, 891. Three stories on the rod itself, then two
on verified examples (next section):

| # | Story |
|---|---|
| S1 | Friction run. A fresh agent adds three services of different kinds (an application, a payment service, a cloud service) with the existing verbs only, against local stand-ins: find, guide, add, use, show, update, verify, remove. It records the number of commands, the time, and every place it had to leave bashy, read source or write code by hand. Nothing is built |
| S2 | Fix what the run found, highest first, until each step is one command whose error names the next command. Anything large is filed, not built |
| S3 | A registered command contributes Today rows through its record, with no code |

### Open source first, and licence compliance (owner, 2026-12-15)

The standing dhnt bashy policy applies to everything in this plan.

- **Favour open source.** Where an open-source service or tool does the
  job, it is listed first in the shortlist and an example works with it.
  Several of the nine do so as data, with no second script: the object
  storage example runs against any open-source store that speaks the S3
  API, and the stand-in servers used in tests are open source or written
  here. Each shortlist record states whether the service is open source
  and under which licence.
- **Any code we release is licence-clean.** An example is written here, by
  the rod, from the service's public API reference; a reference is fact,
  not code to copy. No vendor SDK or sample is pasted in. A third-party
  package is used only inside a Bash# fenced block and only under a
  licence the repository accepts; a vendor command line stays a registry
  record that installs the vendor's own tool and is never vendored. Each
  example records what it was built from and under what licence, and
  third-party notices are updated in the same change.
- **A service's terms are checked too.** The shortlist record carries the
  terms on automated access. Where terms forbid automation the example
  prepares and the person acts (the person-to-person payment example).

Review sends back an example with an unrecorded source or licence.

#### Before an example is bundled in a release (owner, 2026-12-15)

**The rule is general.** It covers every bundled example that touches
anything not under a permissive licence: a proprietary service of any
kind, and any open-source project under a non-permissive licence
(copyleft, source-available, or one with field-of-use limits). Stripe and
PayPal are only the owner's two examples of it.

A skill-script that ships inside a dhnt bashy release is something we
distribute, so the other party's terms apply to it as well as our licence.
For non-permissive open source the record adds one check: nothing of that
project is copied, linked or bundled; the script only calls a copy the
member installed, the same way a non-permissive command line is a
registry record and never vendored. An example is **not bundled until
its compliance record passes**; until then it stays in the repository,
unlisted for release, and a member's agent can still build its own with
the rod.

The record, one per vendor, kept beside the example:

| Check | What passes |
|---|---|
| Developer or API terms | read at the source, with the URL, the document's date and the date read; nothing in them forbids distributing a client that calls the public API with the member's own account |
| Credentials | none shipped, none in tests; the member's key lives only in their secret store. PayPal's developer agreement forbids passing credentials to third parties |
| Vendor code | no SDK, sample or generated client copied in; written here from the public API reference |
| Name and marks | the vendor's name is used only to say what the script works with; no logo, no vendor button art, nothing that suggests partnership or endorsement, and the name is not part of our product, company or domain names. Stripe's mark usage terms restrict those uses; PayPal's branding guidelines require authorised buttons only |
| Card data | the script never sees a card number or bank detail: payment links, invoices and hosted pages only, so no card-data duty falls on the member or on dhnt |
| Test data | stand-in servers and anonymous data only; PayPal allows only anonymous, non-live data in its sandbox |
| Recheck | a date after which the record is stale and the example leaves the bundle until reread |

Read on 2026-12-15 from search summaries only, not from the documents:
Stripe's mark usage terms and app developer agreement, and PayPal's
developer agreement (last updated 2024-11-18) and its policies and
guidelines page. That is enough to write the checks, and not enough to
pass any of them. Nothing here is legal advice. Where a term is unclear
the example stays out of the bundle and the question goes to the owner.

Payment is read first only because its terms are the strictest; the record
is required for every bundled example the rule above covers.

**A hard requirement, enforced by the existing gate (owner, 2026-12-15).**
dhnt bashy is distributed, so every licence requirement of what it
distributes must be met; this is not a guideline. The release already has
a blocking licence gate (`receipt-license`, which runs
`scripts/verify-license-gate.sh` in the bashy repository) for the Go
modules it ships. That gate does not yet look at bundled skill-scripts or
at the terms of a service they call. Story S7 extends the same gate rather
than adding a second check: a bundled example with a missing, failed or
stale compliance record fails the release, exactly as an unaccepted
dependency licence does today.


### A few verified examples (owner, 2026-12-15, later)

dhnt bashy still ships a few examples, to verify the rod works and to be
ready. Members know best which tools they use; we should know from
research which are likely, and have those integrate smoothly.

| # | Story |
|---|---|
| S4 | Three verified examples in `examples/`, one per kind: Slack (application), Stripe (payment), object storage on the S3 API (cloud). Each is the skill-script the rod produced in the friction run, with its contract, a stand-in server test and a catalog entry. Made with the rod, not by hand |
| S5 | Prepared, as data: one file that `bashy apps suggest` and `guide` read, with a record per researched service: API reference, how a token is obtained, terms on automated access, effects, and the date checked. The next service is one record away |

The three were chosen as the top of each research table that has no
example yet (Google Workspace and GitHub already ship). More examples are
added the same way, a few at a time, when the shortlist or a member's
request calls for one.

### Three examples per kind (owner, 2026-12-15, later still)

The owner's point: research on language models finds that a few worked
examples help an agent do a new task of the same kind. That is well
established (in-context, or few-shot, learning), with two cautions that
shape this section:

- the examples should differ in the ways that matter, or the agent copies
  one instance and misapplies it;
- an example helps only if the agent is shown it at the moment of the
  task.

So Sprint 891 ships three examples per kind, nine in all, chosen to differ
in pattern, and the rod hands the nearest ones to the agent that is adding
a service.

| Kind | Example | What it teaches |
|---|---|---|
| Application | Slack | a bot token, paged lists with a cursor, an acting verb (post) behind a go |
| Application | Notion | an integration token, a version header, nested content |
| Application | Linear | one GraphQL endpoint instead of many REST paths |
| Payment | Stripe | a secret key, the money effect, a repeat-safe request key |
| Payment | PayPal | exchanging client credentials for a short-lived token first |
| Payment | a person-to-person request (Venmo, Zelle, Cash App) | no API at all: prepare a request the person sends, record that it was sent |
| Cloud | object storage on the S3 API | signed requests; one script, several providers as data |
| Cloud | Cloudflare | a REST API with a deploy effect behind a go |
| Cloud | a vendor's own command line (AWS or Google Cloud) | wrapping an installed tool instead of calling HTTP |

| # | Story |
|---|---|
| S4 | The nine examples (replaces the three listed above; the first three are the ones from the friction run). Each is thin: two or three read verbs and one acting verb |
| S6 | The rod hands over the nearest examples: `bashy apps guide` and `build` return the two or three closest shipped examples as data, by kind, sign-in pattern and effect. Proof: a fresh agent adds a tenth service of each kind that is not among the examples, with fewer commands and hand edits than in the friction run |

Sprints 892, 893 and 894 are closed as superseded. Their twenty-one
per-service stories are in the backlog at p3 with no sprint: they are
candidates an agent adds with the rod when a member asks, and they are the
test data for the friction run. The research and the lists below stay as
reference for which services to try first. The rules on money and
deploying stay: such a verb waits for the person's go.

No per-service code is added to bashy.

**General, not special-cased (owner, 2026-12-15).** Each integration is an
ordinary example that any member can use. The student and startup use case
decides which ones come first, nothing else.

## Research (2026-12-15, a quick pass)

Four web searches, read from search summaries; no primary report opened.
The data is thin and partly old, and is marked so.

| Question | What was found | Source and date |
|---|---|---|
| Work tools at startups | Slack used regularly by 72% of tech workers, mostly at startups to midsize companies; Gmail and ChatGPT ahead of it | Lenny's Newsletter, 6,500 people, 2025 |
| Engineering tools | GitHub, GitHub Actions and VS Code among the most used; Jira the most used tracker; Linear the fourth most loved tool | The Pragmatic Engineer, 3,000 engineers, 2025 |
| Founders | 78% of founders are technical | Supabase State of Startups, 2,000 founders, 2026 |
| Students, daily apps | No usage survey found for study or productivity apps. Discord used by 45% of college students for socializing | an aggregator page, 2026, weak |
| Payments, startups | Stripe is the usual default for developers; estimates of its US share differ widely (22% to 45%); PayPal, Square, Adyen and Paddle are the other names | several, 2025 to 2026, inconsistent |
| Payments, students | 86% of US college students used a mobile payment app; Venmo the default, then Zelle and Cash App | Sallie Mae and Ipsos, 2019, old |

Not found: any figure for Notion, Canvas or Google Calendar among
students. Those are included below on common knowledge, not on data.

## What exists in `examples/` already

| Need | Example | State |
|---|---|---|
| Mail, calendar, tasks, files | `google` (Gmail, Calendar, Tasks, Drive; the member's own project) | ships |
| Code hosting | GitHub CLI entry in the catalog; `bashy` git verbs | ships |
| Team chat, post only | `club-notify` (Slack, Mattermost) | ships |
| Phone notice | `comms/ntfy` | ships |
| Day view | `today` reads `dhnt.today.app/v1` rows from any app | ships |
| Payment | none. The storefront and professional starters leave payment to the owner's shaping; `apps/buyer.bsh` points to the shop's own checkout | by design |

## Shape of every integration (the same for all three sprints)

- One Bash# skill-script under `examples/`, registered in `catalog.yaml`,
  with `--contract`, `--json`, an embedded skill guide and one worked
  example in its help.
- It talks to the service's public HTTP API with the member's own token,
  kept in the bashy secret store. No vendor SDK; a third-party package is
  used only inside a Bash# fenced block (repository rule).
- Out of the box: `NAME setup` walks the member through getting the token,
  and every error names the next command.
- Read verbs run freely. A verb that sends, posts or charges waits for the
  person's go through the approval chain.
- Tests run against a local stand-in server. No real account, no network.

## Sprint 891: top personal and business applications

First set, chosen from the table above and from what is missing:

| # | Integration | Why first | Verbs (read, then act with a go) |
|---|---|---|---|
| S1 | Slack | the most used work tool that has only a post-only example | channels, unread, read a thread; post |
| S2 | Discord | where student groups and many early communities talk | servers, channels, read; post |
| S3 | Linear and Jira, one script, two records | the two trackers startups use | my issues, an issue; comment, move |
| S4 | Notion | notes and docs for both groups (no usage data found) | search, read a page; append |
| S5 | Canvas | the course system at most US colleges (no usage data found) | courses, assignments due, grades |

Later, each as one more record or script: Zoom, Figma, Trello, Microsoft
365. Google Workspace and GitHub already ship.

## Sprint 892: payment service integrations

dhnt stays out of payment (owner ruling, 2026-12-11): these scripts act on
the member's own account with the member's own key, and dhnt never holds,
moves or sees money. Money is one of the risks only the person may allow,
so every verb that creates a charge, a link, an invoice or a refund waits
for the person's go, with the amount and the payee shown.

| # | Integration | For | Verbs |
|---|---|---|---|
| S1 | Stripe | startups, and students selling something | balance, payments, invoices, failed payments; create a payment link or an invoice with a go |
| S2 | PayPal | both | transactions, invoices; create an invoice or a payment link with a go |
| S3 | Venmo, Zelle, Cash App | students, person to person | none of these offers a public API for personal payments, so no automation: the script prepares a request (who, how much, what for) as a link or a copy sheet that the person sends themselves, and records that it was sent |
| S4 | The starters use them | storefront, professional and artisan | a starter's checkout or booking can point at a payment link made by S1 or S2, as data, with no code in the starter |

Tests use the services' test mode shape on a local stand-in server. No
real key, no real money, ever.

Square, Paddle and Adyen wait until a member asks.

## Sprint 893: an easier day, through Today

Today is the executive summary: counts and links, drawn in three seconds
from cached rows. Each row below is `dhnt.today.app/v1` data from a script
of Sprint 891 or 892, or from an example that already ships. No new view.

| # | Row | For | From |
|---|---|---|---|
| S1 | Reviews waiting on me, my open pull requests, failing checks | both | GitHub |
| S2 | Due this week: assignments and exams | students | Canvas (891 S5) |
| S3 | Issues assigned to me, and what moved since yesterday | startups | Linear and Jira (891 S3) |
| S4 | Money in, failed payments, invoices unpaid | startups | Stripe (892 S1) |
| S5 | Unread mentions in team chat | both | Slack and Discord (891 S1, S2) |
| S6 | A morning brief: the rows above in one short paragraph, with the three things to do first | both | Today itself |

Brainstormed, not planned; each is a backlog todo, and nothing is built on
one sighting:

- an application tracker for internships, jobs and grants, with deadlines
  as Today rows (the professional and founder-bootcamp starters are close);
- a standing weekly update drafted from the week's merged work, for a
  team lead or an investor, sent only with a go;
- a shared expense list for housemates or a founding team, settled by the
  person through Sprint 892 S3;
- class and office-hour times, and a team's meetings, merged into one
  calendar row (Google Calendar already ships);
- a runway line for a startup: balance over monthly spend, from Stripe and
  a figure the founder enters;
- a study group or a standup as a room that opens at the calendar time.

## Sprint 894: cloud services for startups

Added 2026-12-15 on the owner's request, with its own quick research pass
(three searches, read from summaries, about 19:20 UTC).

| Question | What was found | Source and date |
|---|---|---|
| Clouds developers use | AWS 41.8%, Azure 25.1%, Cloudflare 24.6%, Google Cloud 24.5% of respondents; a free account counts the same as a large one | Stack Overflow survey, 2026, via a news summary |
| Market share by spend | AWS 28%, Azure 21%, Google Cloud 14%; Google and Azure growing faster | Synergy, first quarter of 2026, via a vendor blog |
| How startups choose | most begin on one cloud through its credit programme and add others as they grow; AWS slipped from 33% to 30% among AI startups | CB Insights, 2026 |
| Startup hosting and database | Supabase and Vercel lead startup hosting; Supabase gained as the primary database, with Postgres; Supabase Auth at 72% of those who answered | Supabase's own survey of 2,000 builders, 2026; the publisher is one of the products ranked |
| Fast risers | Railway adoption up eleven times in a year, from a small base | Moss spend report, January to May 2026 |
| Credits | AWS Activate from 1,000 dollars up to 100,000 or 200,000 depending on the source; Google up to 200,000, or 350,000 for AI-first startups; Microsoft in milestones up to 150,000; Cloudflare a 10,000 tier without an investor | blog posts and vendor pages, 2026, figures conflict |
| Object storage | not searched. From general knowledge, unverified: S3 is the reference; Cloudflare R2 speaks the same API and charges nothing for data going out | none |

What ships already: `bashy aws`, `bashy gcloud` and `bashy doctl`, and
`gh`. Not found on this install: an Azure command (the repository's tier
table names one), and anything for Cloudflare, Supabase, Railway or Fly.

**Vercel is left out.** It leads the startup hosting survey, but the owner
ruled on 2026-11-24 that bashy avoids Vercel products entirely. That
ruling was about bashy's own dependencies. Whether a member's own Vercel
account may have an example is the owner's call; nothing is planned.

Every provider command line stays what it is today: a registry record that
installs the vendor's own tool on the member's machine, never vendored.
Deploying is one of the risks only the person may allow, so every verb
that deploys, deletes or changes access waits for the person's go.

| # | Story | Why |
|---|---|---|
| S1 | Azure: confirm the command exists and works from a bare install, or add its record | the second cloud by share; named in the tier table, missing here |
| S2 | Cloudflare record and skill-script: Workers and Pages deploy with a go, DNS read, R2 buckets | third in developer use; a credit tier with no investor needed |
| S3 | Supabase skill-script: projects, database status, auth users count, storage buckets; migration with a go | leads startup database and auth in its own survey |
| S4 | Object storage, one skill-script for any store that speaks the S3 API (S3, R2, Spaces, Google's interoperable mode): list, get, presign; put and delete with a go | one script, four providers, as data |
| S5 | Cloud spend and credits as Today rows: month to date per provider, credits left and their expiry date | startups run on credits, and an expiry is a date nobody watches |
| S6 | A startup's first deploy from a starter: one worked route from a shipped starter to a running app on the member's own cloud account, by the errors and help alone | the knowledge level assumed is a computer science student's |

Later, each one more record: Railway, Fly, Render, Neon, Firebase.

## Acceptance (each sprint)

Each story's script passes its contract and its stand-in server tests, is
listed in the catalog, and `NAME setup` followed by one read verb works
for a member who has only the service's own account. For Sprint 892, no
verb that moves money runs without a recorded go. For Sprint 893, Today
shows each row within three seconds from cache, and a member with none of
the services connected sees no empty rows.

## Not in this plan

A store, hosted credentials, a shared OAuth project, any payment handled
by dhnt, or anything coded for one kind of member.

## Sources

- [Stack Overflow survey 2026, via Virtualization Review](https://virtualizationreview.com/articles/2026/10/06/stack-overflow-survey-aws-leads-cloud-usage-azure-and-google-nearly-tied.aspx)
- [CloudZero: cloud service providers, Synergy figures](https://www.cloudzero.com/blog/cloud-service-providers/)
- [CB Insights on AI startups and cloud providers](https://www.cbinsights.com/research/?p=176382)
- [Supabase: State of Startups](https://supabase.com/state-of-startups)
- [Moss: cloud infrastructure spend, January to May 2026](https://www.getmoss.com/vendor-market-spend/cloud-infrastructure)
- [Better Stack: startup cloud credit programmes 2026](https://betterstack.com/community/comparisons/best-startup-cloud-credit-programs/)
- [AWS Activate, Microsoft and Google for startups compared](https://guptadeepak.com/aws-activate-vs-microsoft-for-startups-vs-google-for-startups/)
- [Stripe: mark usage terms](https://stripe.com/legal/marks)
- [Stripe: apps developer agreement](https://stripe.com/en-be/legal/app-developer-agreement)
- [PayPal: developer agreement](https://www.paypal.com/us/legalhub/paypal/devterms-full)
- [PayPal: policies and guidelines for developers](https://developer.paypal.com/api/rest/reference/policiesandguidelines)
- [Lenny's Newsletter: what's in your stack, 2025](https://www.lennysnewsletter.com/p/whats-in-your-stack-the-state-of)
- [The Pragmatic Engineer 2025 survey](https://newsletter.pragmaticengineer.com/p/the-pragmatic-engineer-2025-survey)
- [Supabase: State of Startups 2026, key takeaways](https://www.producthunt.com/p/supabase/the-state-of-startups-2026-key-takeaways)
- [Worldmetrics: college students and social media, 2026](https://worldmetrics.org/college-students-social-media-statistics/)
- [Stripe newsroom: Forrester 2026](https://stripe.com/newsroom/news/stripe-named-a-leader-by-forrester-2026)
- [Red Stag: Stripe market share](https://redstagfulfillment.com/what-is-the-market-share-of-stripe/)
- [The Motley Fool on the Sallie Mae and Ipsos survey, 2019](https://www.fool.com/investing/2019/06/24/a-foolish-take-which-mobile-payment-apps-are-us-co.aspx)
- [NerdWallet: what college students need to know about payment apps](https://www.nerdwallet.com/article/finance/what-college-students-need-to-know-about-payment-apps)

## Revisions

| Date | Change |
|---|---|
| 2026-12-15 | First version |
| 2026-12-15 | Sprint 894 added: cloud services for startups, with its research |
| 2026-12-15 | Owner correction: rod not fish, made for agents. One sprint (891, three stories); 892 to 894 closed as superseded; per-service stories to backlog |
| 2026-12-15 | Owner: keep a few verified examples and a researched shortlist as data; stories S4 and S5 added to 891 |
| 2026-12-15 | Owner: three examples per kind so agents learn by example; S4 widened to nine, S6 added (the rod returns the nearest examples) |
| 2026-12-15 | Owner: open source first and licence compliance stated for every example and shortlist record |
| 2026-12-15 | Owner: a bundled example must not breach the vendor's terms; compliance record required before bundling, Stripe and PayPal first |
| 2026-12-15 | Owner: the rule is general, for any proprietary service and any non-permissive open source; Stripe and PayPal were examples |
