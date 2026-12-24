---
id: 611d8c8b0998
kind: test
title: agentos baseline failure in TestConfirmResumeAnswers
seq: 4834
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:41:00.193076Z
closed: 2026-12-24T10:17:51.00242Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestConfirmResumeAnswers failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing. Failing subtests on both revisions include TestConfirmResumeAnswers/an_answer_for_another_operation_does_not_apply, TestConfirmResumeAnswers/yes_for_the_token_runs_it_without_asking. Compare isolation against running after TestAgentIdentityGate cases.
