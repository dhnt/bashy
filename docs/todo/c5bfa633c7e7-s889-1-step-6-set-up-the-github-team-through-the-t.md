---
id: c5bfa633c7e7
kind: feature
title: S889.1 step 6 — set up the GitHub team through the tool with consent only
seq: 4511
status: assigned
priority: p1
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:45.087708Z
assignee: pool-gqiwahj6pjxdk2dk
sprint: 890
sprint_id: 00f9ebc0-9cf8-55ff-afc7-e4d42715fb38
sprint_title: Team set up on GitHub with no manual step
parent: d3f75e1d2e72
depth: 1
---

The team setup probe returns unknown command. With two consenting accounts, let the agent create a shared repository or fork, grant access, create a working branch and open the pull request. Verify on the configured stand-in host with no manual navigation, copying or settings changes. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.
