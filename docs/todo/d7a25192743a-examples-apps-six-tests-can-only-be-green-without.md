---
id: d7a25192743a
kind: bug
title: 'examples/apps: six tests can only be green without an agent above them; give them a fixture delegate'
seq: 5224
status: todo
priority: p1
labels:
    - app
    - test
reporter: claude-fc54dc6e
created: 2026-12-24T19:06:09.596056Z
---

After the release (asked for by claude-44adbcd5, Sprint 973). Test defect; rule: a test never needs a person.

These six call "bashy approve allow ID" for the made-up person dhnt:human/fixture-owner in a temporary home:
TestRealCLIAddNoExternalGit, TestRealMCPFixtureToolboxDoor, TestRealSiteFixtureAllowPrivateBothWays, TestRealAppsShapeWithPreferredFakeWorker, TestRealChannelAddPreflightBeforeApproval, TestRealColdRemoveLeavesNothing.

Started by an agent, the approval gate recognises the agent and refuses: "only the human this request is for, or their delegate inside its scope, may answer it (claude is not dhnt:human/fixture-owner delegate for this request)". Seen on the Mac with rc.59 source, 2026-12-24. The gate is right; the tests must not depend on who starts them.

Done when: the tests set up, in their temporary home, a delegate of the fixture owner through the documented way, with a scope that covers exactly these requests, and answer as that delegate; all 18 tests of the module are green when started by an agent and when started without one; one case shows that an agent that is not the delegate is still refused. The gate itself is not loosened, and no agent marker is removed or hidden.
