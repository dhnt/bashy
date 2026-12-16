---
id: 4a4a7bc04e2c
kind: bug
title: Sprint review can select retired lower-band reviewers despite author-band 4
seq: 4635
status: todo
priority: p1
created: 2026-12-16T04:29:11.56895Z
---

Recovery observed on all four submissions: with author-band 4 and exclusions for Claude, author tool, ycode and other bindings, selector chose retired L3 codex-gpt5.6-luna or agy-gemini3.6-flash. Assignment guard refused; no launch or override. Source yoke/pkg/weave/sprint_assign.go sprintReviewDispatch filters e.Band <= band then seatPanel, permitting lower band; exact installed selector/cached roster still needs comparison. Owner requires cross-vendor equal-or-higher L4. Fix forward as small separate story; no dev runs. Steward notified immediately. Route owning implementation through steward if outside 896 test-only scope.
