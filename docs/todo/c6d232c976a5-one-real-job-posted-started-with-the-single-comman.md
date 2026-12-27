---
id: c6d232c976a5
kind: task
title: 'One real job: posted, started with the single command, delivered by pull request, merged and paid, plus one bid prepared for the owner'
seq: 5179
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T07:47:50.862704Z
sprint: 988
sprint_id: 3d5601e4-02cd-5ecf-a98e-b89ef832b8e6
sprint_title: 'Contracting with dhnt/bashy: a job page you can post anywhere, one command to start work, and a proof when it is accepted'
depends:
    - 24288ab6d4ff
    - 317f18a10e4d
    - 4bf9ae19d351
    - 3b6005e74673
---

Rescoped with the owner's go, 2026-12-25. docs/plan-contracting-with-bashy.md, story 4. Last in the sprint. Our own Freelancer.com connector stays on test addresses; their official assistant connection is used instead. The spending limit is the owner's and is not written here.

## Earlier text

Read 2026-12-23: API terms (last changed 2017-12-21) do not name bidding or posting; they forbid going round access limits. A search excerpt of the User Agreement, section 33, says bots and API access need written consent: read the full text first, and ask their support if unclear. Client fee: the greater of 3% or 3 USD on award; freelancer fee: the greater of 10% or 5 USD.
- Check endpoints, fields and headers of examples/freelancer against the official docs and their sandbox (5752b4aec's checklist); fix connector and stand-in together.
- The person posts the job and submits each bid; bashy prepares the text. No unattended bids.
- Start with one small fixed-price job. Talk and payment stay on Freelancer.com; the work goes through one dhnt sprint and its checks.

Triage 2026-12-27: this is the only story for the first real paid job. Another story for the same job, S985.5, now covers only the post about it. So the two parties are two different owners, each with their own account, and what worked or failed is recorded here for that post. Added dependency: 3b6005e74673, the contributor page, which its own triage says is needed before the first real contractor. The connector check under "Earlier text" is not part of this story: 5752b4ae7cf2 owns it, and it is needed only if our own Freelancer.com or PayPal connector is used. 65faf10403f7 is the rehearsal with stand-ins, not this job.
