---
id: 06336c065d97
kind: test
title: 'bashy agentos: fixtures out of step with the catalog and generated files'
seq: 4975
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:05.168942Z
closed: 2026-12-24T09:58:58.371045Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11 (bashy internal/agentos at 76925b58/255cbeeb); not caused by the agent session: fails in a plain environment too. TestFleetExamplesHeadersAndSecretsGuard (fleet_examples_test.go:220): expected 16 tool files, found 15. TestZcodeGLMRoutingAndCredentialProjection (installagent_zcode_test.go:156): resolved zcode/glm-5.4, want zcode/glm-5.3. TestEmbeddedAdaptersMatchSourceTree (adapter_dispatch_test.go:429): missing embedded adapter examples/drop/drop.bsh (run go generate ./internal/agentos/adapterembed). TestCommonOptionsVocabularyReport (common_options_test.go:257, report only; cause not read). For each: is the test or the catalog/generated file stale.
