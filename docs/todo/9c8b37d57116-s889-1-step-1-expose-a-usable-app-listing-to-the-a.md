---
id: 9c8b37d57116
kind: feature
title: S889.1 step 1 — expose a usable app listing to the assistant
seq: 4506
status: todo
priority: p1
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:42.718185Z
sprint: 839
sprint_id: 9d741984-c54d-57c4-a4ba-d666dd7e18e6
sprint_title: 'Store listings in the assistants people already use: OpenAI and Anthropic first, Google next; other vendors tracked'
parent: d3f75e1d2e72
depth: 1
---

The starter installs locally. The publish probe returned command not found and left no listing for the assistant to use. Coordinate the store entry point with the member index in b4a7f7bd. No live store submission is part of this test. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.
