---
id: 39eb88854b52
kind: bug
title: Circle lease approval records the serving process sprint instead of the requested sprint
seq: 4572
status: todo
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:36:33.980868Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

Yoke a0bc7f20 pkg/weave/circle_host.go:30–39 includes the requested sprint in the signed-off arguments but omits ApprovalSpec.Sprint. pkg/ask/approval.go:188–192 defaults it to the serving environment. Lines 755–760 check the delegation against this stored value.

Offline TestS896LeaseScope called circleApproval for sprint 896 twice with synthetic identities and cancelled contexts. The stored sprint was empty with BASHY_SPRINT unset or empty, and 123 when the environment specified 123. The arguments still carried 896. Both unanswered decisions denied. TestS896Approval used the same approval shape with empty host sprint and local Decide calls without channel or actor attribution. An approval delegation restricted to 896 was refused. A named approval delegate without a sprint restriction was accepted and attributed. This prevents a correctly scoped delegate from acting reliably. No live approval or remote lease was attempted.
