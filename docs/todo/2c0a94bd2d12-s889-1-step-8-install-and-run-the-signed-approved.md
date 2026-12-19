---
id: 2c0a94bd2d12
kind: feature
title: S889.1 step 8 — install and run the signed approved app from the listing
seq: 4512
status: done
priority: p0
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:45.517758Z
assignee: codex-shape
sprint: 842
sprint_id: 748b4fe4-c444-5f07-9950-06571759f838
sprint_title: 'Published apps: a developer''s app is the upstream for many owners (developer assumed at CS student level)'
closed: 2026-12-19T09:12:55.32326Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T09:09:38.446355Z
parent: d3f75e1d2e72
depth: 1
---

No signed install link reached the searcher after the listing failed. Verify the signed release and serve the approved result in the second home. Blocked on publication, no isolated installer defect established. See f300f9ac. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.

## Blocked for review, 2026-12-15

Source inspection at bashy 251ddf19 and yoke a0bc7f20. Publication now supplies a signed link. The remaining blocker is how a fresh buyer authenticates the exact directory origin, member ID and Ed25519 publisher key before contact or install. No independent binding for that tuple is available in this journey.

- bashy internal/agentos/directory.go:43–54 loads or creates a local signing key per origin and profile. internal/agentos/directory_release.go:55 signs the release with that key. Yoke pkg/fleet/cloudboxfake/directory.go:15–32 records the first key at the relay. Neither the relay nor the listing can establish identity for the buyer.
- bashy tests/starter-gate-e2e/setup_test.go:66–77,141–162 seeds an account and local pairing. members_test.go:129–137 attempts contact after sign-in. The independent Git host authenticates its caller at /user but has no publisher-key attestation (268–299). Team consent at 182–183 comes after first contact and covers repository operations only.
- Yoke pkg/social/provider.go:88–96 asks the same hub for provider proof. pkg/social/links.go:20–49 checks an external README backlink to a profile URL. It authenticates neither the directory key nor the choice of publisher account when that account comes from the hub. The proposed signed index story 6788dbbf7c5c remains open. A self-signed index would still need an independent trust anchor.
- Yoke pkg/fleet/directory_release.go:78–145 reads independently approved local cards. Only directory_release_test.go writes the file. pkg/fleet/apps.go:321 and shaped_import.go:101–115 use this gate before checkout. Sprint 887 confirmed no independent binding in its local book (MB 18476). Its prior gate at bashy 251ddf19 with isolated yoke 36673965 reported missing trusted card key at step 8 (MB 18467). No new test was run here.

### Proposed consent flow for review only

An independent issuer trusted by the buyer must verify the publisher account's authority for the exact directory and profile, plus possession of the directory key. With publisher consent the agent publishes a signed, expiring binding. Before first contact or direct install, the buyer agent retrieves and verifies it using an independently established issuer key and checks scope, expiry and revocation. Bind buyer consent to the verified identity, origin, profile and key fingerprint, then persist the exact approved tuple privately. Refuse absent, stale, substituted or changed bindings pending fresh verification and consent. Consent cannot authenticate a key by itself.

The issuer, authority mapping and product enrollment path are missing. Potential integration points are bashy internal/agentos/directory.go, yoke pkg/social for independent proof retrieval and pkg/fleet/directory_release.go for validated local storage. Keep fleet.VerifyDirectoryContact(base, person, listing) for 887 and SaveApp for install. A future gate must exercise product enrollment before step 4 with an independent stand-in issuer and preserve the receipt, revision, signature and served-content assertions in members_test.go:137–160,224–246. No copying keys between homes, first-seen trust or manual setup. No implementation or gate changes made.

Execution order (2026-12-19). First delivery. Reconcile the accepted 886 enrollment commits (bashy e0cca12b, yoke 15864fe3) with current heads. Reuse confirmMemberPublisher and native-members. Prove fresh buyer digest consent, signature, exact approved revision and served output. Reject missing or substituted trust. No seeded keys.

Integration finding. Current Bashy e0f61269 lacks approved publication from 07f239c4 and issuer confirmation from e0cca12b. Yoke 71083ffd lacks the enrollment changes ending at 15864fe3. Reuse those scoped changes and confirm the publisher before addressed contact. Keep the approved revision check through install and serve.
