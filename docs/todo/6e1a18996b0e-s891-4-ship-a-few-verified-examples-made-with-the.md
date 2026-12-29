---
id: 6e1a18996b0e
kind: feature
title: 'S891.4: ship a few verified examples made with the rod: one application (Slack), one payment service (Stripe), one cloud service (object storage on the S3 API)'
seq: 4541
status: wontfix
priority: p1
labels:
    - rod
reporter: owner
created: 2026-12-15T19:23:31.751259Z
sprint: 891
sprint_id: b6311bca-6ae1-5b6f-8d2c-ceb84f0a6e34
sprint_title: 'The rod: an agent finds and adds any app or service as a Bash# skill-script, one command per step'
closed: 2026-12-28T13:07:23.007993Z
---

Owner, 2026-12-15: dhnt bashy still provides a few examples that verify the rod works. Spec: docs/plan-student-startup-integrations.md, 'The rod comes first' and 'A few verified examples'. Each is the skill-script the rod produced in the friction run, kept in examples/ with its contract, a stand-in server test and a catalog entry. Made with the rod, not written by hand: a step that needed hand-written code is a friction for S891.2. A live check against a real account runs only where the owner has one and gives a go; it is not acceptance.

Note 2026-12-27: e94814428b5e (Sprint 974) also builds a Stripe script. Keep one: check that story before building the Stripe example.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Deferred: Sprint 891 closed as won't do at the owner's word, 2026-12-28; never started. Can be picked up again if needed.
