---
id: 8fe2e376ff47
kind: task
title: 'S891.7: compliance record for every bundled example that touches a proprietary service or non-permissive open source: terms, credentials, no copied code, name and marks, card data, test data, recheck date'
seq: 4544
status: todo
priority: p1
labels:
    - rod
    - compliance
reporter: owner
created: 2026-12-15T19:30:11.13007Z
---

Owner, 2026-12-15: a Bash# skill-script bundled with a dhnt bashy release must not breach the vendor's licence or terms. Spec: docs/plan-student-startup-integrations.md, 'Before an example is bundled in a release' (seven checks). Read each vendor's current developer or API terms and mark or brand rules at the source and record URL, document date and date read. An example is not bundled until its record passes; until then it stays in the repository, unlisted for release. A release check refuses a bundled example with a missing, failed or stale record, and the error names the record to complete. An unclear term is not decided by an agent: the example stays out and the question goes to the owner through bashy approve request. Not legal advice.

Amended 2026-12-15 (owner): Stripe and PayPal were only examples. The rule is general: every bundled example that touches a proprietary service of any kind, or an open-source project under a non-permissive licence (copyleft, source-available, field-of-use limits), needs a passing record. For non-permissive open source nothing of the project is copied, linked or bundled; the script calls a copy the member installed. All nine examples of S891.4 are in scope; payment is read first.

Amended 2026-12-15, later (owner): dhnt bashy is distributed, so licence requirements must be met; a hard requirement, not a guideline. Enforce it in the existing blocking gate, not a new one: the release target receipt-license runs scripts/verify-license-gate.sh (bashy repository), which today covers shipped Go modules only. Extend that gate to every bundled skill-script: a missing, failed or stale compliance record fails the release.


Reopened 2026-12-28 at the owner's word, p1 in the backlog, after Sprint 891 closed. To be settled before the release v1.0.0-rc.64: either each bundled example has a passing record, or it is not bundled.
