---
id: e68079e120af
kind: test
title: 'outpost: upgrade tests call the real internet; make them local (patch ready)'
seq: 5244
status: todo
priority: p2
labels:
    - outpost
created: 2026-12-24T20:14:27.304688Z
---

**Defect (test, not product).** Tests of the outpost package `internal/agent/upgrade` call the real internet. `TestWorker_GuardSharedBinary/XDG_unset` went red on the Linux lane in a minute when the network did not answer: its accepted push downloads `https://example.com/x` in the background and the test gives it 1 s.

**Measured on macOS at e1633e65** (whole suite with Go's name-lookup log, 3141 passes): only this package looks up outside names, 8 lookups: 4 for `example.com`, 4 for a name under `.invalid`. Tests seen: TestWorker_GuardSharedBinary, TestWorker_AllowsCleanBuild, TestPushAcceptsNewer, TestWorker_NoModeGateAppliesPush, TestWorker_AllowsWhenInstalledViaInstaller, TestWorker_AllowsWhenMarkerMissing, TestWorker_MinFromMatchesAcrossShapes, and TestApplyRefusesQuarantinedRelease (its lookup is logged under the next test). More tests of the package can share an open connection without a lookup of their own.

**Second flaw found on the way.** Some of these tests end while the download still runs. With a fast answer it writes into the temp folder while that is being removed ("directory not empty"). The slow internet hid it. One test also staged at `/bin/outpost`.

**Fix (patch ready, tests only, three files).** One helper, `keepLocal`: each worker the tests make gets a client that can only reach a local server answering 404, and a test ends only when its download is over.

**Checked:** no outside lookup left; the same 150 names pass; 20 repeats with the race check; 3 repeats with the internet blocked. Whole suite with the internet blocked: no other test needs it. Not covered: tests only built for Linux or Windows, and tests that need a running podman or Kubernetes test tools.

**Order:** first outpost commit after the release, with the podman follow-up (080118d1252a).
