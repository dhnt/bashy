---
id: 2f40f0381977
kind: bug
title: 'webconsole account refresh: authorization rests on a forwarded header being present, and replies carry raw error text'
seq: 5000
status: done
priority: p1
labels:
    - account
    - security
reporter: claude
created: 2026-12-21T19:04:25.135668Z
assignee: agy-gemini4-carbon
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account: fix the inspection findings, then the registered-command rule for credentials'
points: 3
closed: 2026-12-23T20:46:17.923571Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T20:46:02.805481Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

As written. Checked on 2026-12-23: the outer handler strips the forwarded header from non-loopback peers only, so the case to settle is a LOOPBACK caller that forges it, above all when sign-in is required. Write that test first. If it is admitted, use the existing stricter owner check (cloudOwnerVerified); keep a genuine signed owner request through the portal working, with a test.

## Original scope (background only)

Found by code reading on 2026-12-21. The first item is suspected, not proven.

1. Suspected. authorizeAccountsRefresh (yoke/pkg/webconsole/panel_accounts.go:396) returns true when coopauth.ArrivedViaCloud(r) is true, which is only the presence of the X-Forwarded-Prefix header (yoke/pkg/coopauth/coopauth.go:185). The stricter cloudOwnerVerified (yoke/pkg/webconsole/host_auth.go:249: loopback peer, fresh signature, configured owner) is not used. isSameOrigin also passes a request with neither Origin nor Referer. Not traced: whether an outer handler or StripSpoofedTrustHeaders already rejects such a request before this check.

First step: a test that posts to the refresh routes with a forged X-Forwarded-Prefix and no session, from a loopback and a non-loopback peer. If it is admitted, that is the defect; if refused, keep the test and close this part.

2. Confirmed. Refresh replies include err.Error() (panel_accounts.go:358,375,381). The CLI maps every error to a fixed code (classifyError, yoke/pkg/accounts/cmd.go:126) so that raw text such as a store or lock path never reaches the caller. The console should return the same codes.

Acceptance: the forged-header test above; refresh error replies carry a fixed code and no raw error text, with a test.
