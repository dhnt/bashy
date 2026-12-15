# Plan: everyday integrations for the student and startup use case

Owner request, 2026-12-15: three side efforts. Sprints 891, 892 and 893,
all in backlog. They run beside the main path (Sprints 886, 887, 846, 839,
842, 890), never ahead of it.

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
