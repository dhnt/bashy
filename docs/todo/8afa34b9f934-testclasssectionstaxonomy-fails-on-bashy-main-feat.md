---
id: 8afa34b9f934
kind: test
title: 'TestClassSectionsTaxonomy fails on bashy main: featured has 36 commands, want 35'
seq: 4952
status: done
priority: p1
labels:
    - bashy
created: 2026-12-21T09:57:11.071013Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:10:48.080428Z
closed_by: claude-opus5.5
---

Fresh clone of bashy f2e1c951 on the dev box, GOWORK=off go test -run TestClassSectionsTaxonomy ./internal/agentos: commands_sections_test.go:167 featured has 36 commands, want 35 (Sprint 167 decision of record). Not venue-dependent on its face. Find the commit that added the 36th featured command (bisect), then classify: a command wrongly featured (product) or a decision of record that changed without the test (test). Fix where the cause lives.

## Root cause, 2026-12-21

Bisected by the featured rows' history (`git log -L` on `featuredRows` in bashy `internal/agentos/commands_sections.go`): 0bf2cab1 (2026-12-08) restored the featured screen to 35. 9c1fa7cd (2026-12-14, Sprint 865 story 70031ecfa9a7, "bashy <agent-tool>: on an error, ask the agent itself to diagnose and fix it") added `fix` to the "session" row, making 36, and did not touch the test. That story does not ask for the first screen. Classification: product defect against the Sprint 167 decision of record (35), the same case 0bf2cab1 fixed for `feedback`. Fix by that precedent: `fix` leaves the featured row and stays a visible front-door verb under "more"; the test is unchanged.
