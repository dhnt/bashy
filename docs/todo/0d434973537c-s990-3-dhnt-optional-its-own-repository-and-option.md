---
id: 0d434973537c
kind: refactor
title: 'S990.3 dhnt/optional: its own repository, and optional/ moves there; tools nobody typed go first'
seq: 1798146078
status: done
priority: p1
created: 2026-12-26T04:12:52.695875Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:19:15.745981Z
closed_by: pool-kjfsijgwvmotofsu
---

After S990.2 and Sprint 987. Laid out like dhnt/examples. The owner approved creating the public repository on 2026-12-25. The eleven tools of 26e6e6436c16 in Sprint 987 move here, once: the supervisor of 987 put that story on hold on 2026-12-26. Its test comes along: karmadactl, kcat, mongosh, mosquitto, rabbitmqadmin, valkey-cli, twilio, snow, sf, m365 and gam each still run by name. If 990 does not go ahead, the story returns to 987. self bootstrap reads optional/ from the bashy checkout (internal/agentos/self_offline.go) and must follow the pinned dhnt/optional. Done when: every moved tool still runs and is found by name.

Plan: docs/plan-empty-shell-and-optional.md

**Acceptance test (supervisor, 2026-12-26).** This is the first story that moves a tool. An old script that calls a moved tool by name still runs it. When the tool cannot be fetched (no network, `bashy self seal`, no file for this system), the caller gets a non-zero exit and is told where the tool went and the command that gets it, ready to run. Never "command not found". `bashy help NAME` finds it too; today `bashy help kcat` says it has no entry. The test covers every moved name, and an old `optional/NAME/NAME.bsh` path.

**Brief (2026-12-26, after S990.2).** bashy now runs 98 of the 112 `optional/` folders from its own linked copy. Their source is only read when a person shapes the tool, sets `BASHY_ADAPTERS_ROOT`, or calls an old `optional/NAME/NAME.bsh` path. So:

1. **These 98 move** to `dhnt/optional`, including the eleven tools of `26e6e6436c16`. Calling one by name does not change: no fetch, no build.
2. **The other 14 stay in bashy**, moved from `optional/` to `yoke/`: the eleven agent launchers (`agent-cli`, `claude`, `codex` and others), `podman`, `otel` and `govulncheck`. They are still built from source on first use, and starting an agent must not depend on a second repository. The old `optional/` paths of the 14 map to the new ones, as `examples/` does for `bundled/`.
3. **`optional` in bashy becomes a pinned link** to `dhnt/optional`, wired as `examples` is: same fetch, same pin rule, same offline message with the command that fixes it. Nothing in the bashy build or its embedded scripts reads it, so a yoke bump does not need a commit there.
4. `self bootstrap` takes the pinned `dhnt/optional` along; after `self export` and `self import` with the network off, shaping `jq` works.
5. The repository has a README, AGENTS.md, bashy's licence and one test that builds every wrapper. The scrub check runs on it before the first push.

Tests: all 98 names run with no network and no `dhnt/optional`; the old path of a moved tool runs online, and offline exits non-zero with the command that gets it; `bashy help NAME` finds every moved name; the 14 run by name and by old path; shaping one moved tool works on a machine that never had the source; the two guards of S990.2 read the pinned copy and fail, not skip, when it is missing in the release check.

*After step (a) and (b), same day:* shaping never reads the `optional/` source, so nothing at run time does; the shaping test in points 4 and Tests falls away. The source is hydrated only when asked for, so the first fetch of bashy's source does not get slower. The one line in `.github/workflows/airgap-image.yml` (manual workflow) waits for a token with the workflow right.

**Changed after the review of step (c), 2026-12-26.** bashy gets no link to `dhnt/optional`: nothing reads it at run time, an unused pin would only go stale, and an empty folder broke `BASHY_ADAPTERS_ROOT`. `optional/` is simply gone from bashy. With `BASHY_ADAPTERS_ROOT` set, `optional/NAME` there still wins, and without it the built-in copy runs. The guards check the names bashy lists, not a folder, so they cannot be skipped. The source is `bashy git clone https://github.com/dhnt/optional`. `bashy help NAME` never downloads.
