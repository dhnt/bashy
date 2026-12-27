---
id: 516e7ebe4737
kind: feature
title: 'B4 Developer contracting sites: find work, draft for approval, track contracts and income'
seq: 4743
status: todo
priority: p2
reporter: claude-fable5.2
created: 2026-12-17T10:37:28.162814Z
sprint: 920
sprint_id: 0ccd9ad1-8e0a-5a8a-b4b6-193ba39baf02
sprint_title: 'Everyday users B: expand assistants, messengers (outgoing only) and apps'
---

Owner, 2026-12-17: fourth category of Sprint 920. A developer or small shop asks their assistant to find matching contract work, draft a proposal and track contracts and income. Record and ranked list: docs/plan-everyday-users-2026-12.md section 4.5. Depends on B0 (confirm each route and the terms at the source). Three tiers: (1) read: search, alerts, tracking through an official MCP or API only; first Upwork (official MCP for freelancers), Freelancer.com (public API), HackerOne (personal token), Algora, GitHub Sponsors, Open Collective. (2) draft: proposals and messages written locally for the person to read, with AI help disclosed where the site's terms ask. (3) submit: only through an official write endpoint, one item at a time, each after the person approves that item through the approval chain; no batches, no unattended loops. Never a scraper or driven browser: Upwork, Fiverr, LinkedIn and BOSS Zhipin ban accounts for it. No Chinese site offers a person an API, so none is a target until B0 finds a route. Each site added the rod way, a Bash# skill-script around its own MCP or API. Check: unattended run against a fake site server: a search returns jobs, a draft is produced, a submit without approval is refused, and with a test-given approval exactly one item is sent.

Owner, 2026-12-17 (docs/plan-everyday-users-2026-12.md section 6): B4 has two sides and stays one story. The client side comes first, because the owner will offer Sprint 920 work on these sites: post a job, read bids, pay, each a person-approved action through an official route (Fiverr MCP is buyer side; Upwork has a client API; both to confirm in B0). Each job is also posted in the dhnt directory with "apply through bashy" as the route. This is the first pilot item for a paid outside contributor, since the contractor is also the user.

Sprint 926 (2026-12-17): the client side (post a job, read bids, award, milestone release) is built in Sprint 926 story 41109581632f for the paid-work e2e; this story keeps the developer side and the other sites.

Note 2026-12-27: recipes, posting and the bid sheet are built in 24288ab6d4ff (Sprint 988). This story keeps finding work and tracking contracts and income.
