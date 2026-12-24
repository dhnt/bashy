---
id: c6d232c976a5
kind: task
title: 'Freelancer.com for real: check rules and connector, then one posted job and one bid'
seq: 5179
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T07:47:50.862704Z
sprint: 974
sprint_id: 59e3105c-933a-5054-9b6f-5713d7035575
sprint_title: 'First real paid run: a test shop with one-tap payment, and one job on Freelancer.com in both directions'
---

Read 2026-12-23: API terms (last changed 2017-12-21) do not name bidding or posting; they forbid going round access limits. A search excerpt of the User Agreement, section 33, says bots and API access need written consent: read the full text first, and ask their support if unclear. Client fee: the greater of 3% or 3 USD on award; freelancer fee: the greater of 10% or 5 USD.
- Check endpoints, fields and headers of examples/freelancer against the official docs and their sandbox (5752b4aec's checklist); fix connector and stand-in together.
- The person posts the job and submits each bid; bashy prepares the text. No unattended bids.
- Start with one small fixed-price job. Talk and payment stay on Freelancer.com; the work goes through one dhnt sprint and its checks.
