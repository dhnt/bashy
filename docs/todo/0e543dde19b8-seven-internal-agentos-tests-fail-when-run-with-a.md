---
id: 0e543dde19b8
kind: test
title: 'Seven internal/agentos tests fail when run with a -test.run filter: commands read the test binary''s own arguments'
seq: 1798146082
status: done
priority: p1
labels:
    - release
reporter: claude-opus5.5
created: 2026-12-26T09:33:14.711538Z
assignee: pool-kjfsijgwvmotofsu
sprint: 987
sprint_id: e842fc68-2197-58ad-9825-0418c6a89bfe
sprint_title: 'Examples in their own repository: bundled/ stays with bashy, the rest is fetched when used'
closed: 2026-12-26T11:33:55.915675Z
closed_by: pool-kjfsijgwvmotofsu
---

Found during the Sprint 987 landing check (2026-12-26), proven on a fresh clone of bashy main 887ff68d, so it predates 987. Tests: TestInboxInstanceReaderSeparatesReusedLabel, TestQuotaHints, TestQuotaAnalyzeConsentHint, TestPruneOverviewMountsAndRemovesNothing, TestReleaseBareInvocationIsAUsageError, TestStewardDutyJournalKeepsFailureText, TestStewardSphereChat. Each fails when agentos.test runs with -test.run REGEX and passes alone. Root cause (test defect): these tests execute a Cobra command without SetArgs, so Cobra falls back to os.Args[1:] and parses the -test.run regex as a subcommand, e.g. inbox_peek_test.go:258: unknown command '<regex>' for 'inbox'. Fix: call SetArgs with an explicit list (empty when none) in each test, or in the shared helper that builds the command. Verify: the 6-part split with the same -run lists is green, plus each test alone. Fix before the next tag (known red tests are fixed, not deferred).
