---
id: 8afa34b9f934
kind: test
title: 'TestClassSectionsTaxonomy fails on bashy main: featured has 36 commands, want 35'
seq: 4952
status: todo
priority: p1
labels:
    - bashy
created: 2026-12-21T09:57:11.071013Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Fresh clone of bashy f2e1c951 on the dev box, GOWORK=off go test -run TestClassSectionsTaxonomy ./internal/agentos: commands_sections_test.go:167 featured has 36 commands, want 35 (Sprint 167 decision of record). Not venue-dependent on its face. Find the commit that added the 36th featured command (bisect), then classify: a command wrongly featured (product) or a decision of record that changed without the test (test). Fix where the cause lives.
