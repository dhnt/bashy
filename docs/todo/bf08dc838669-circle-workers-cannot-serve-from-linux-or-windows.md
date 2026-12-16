---
id: bf08dc838669
kind: bug
title: Circle workers cannot serve from Linux or Windows outposts
seq: 4566
status: doing
priority: p1
labels:
    - remote-worker
reporter: instance/5804e751-b7b5-4b9a-8da8-ba15ace628e5
created: 2026-12-15T20:33:34.525899Z
assignee: pool-5fpm4wdenammxhgf
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: 9e0ad5cda6b6
depth: 1
---

S896.2 finding from 9e0ad5cda6b6.

The production backend rejects every OS except darwin before offering or starting a worker. See yoke a0bc7f20 pkg/resources/agent_pool.go:40, pkg/resources/circle_worker.go:27–30 and 127–130, and pkg/weave/circle_host.go:75–90. A Linux or Windows serving outpost cannot qualify even with the tool installed. This finding comes from the explicit OS check. No remote OS run was attempted. TestGatewayAgentRendezvousCircle uses a fixture backend at pkg/weave/circle_e2e_test.go:82.

TestS896Binding observed the Darwin policy with synthetic inputs. The Linux and Windows conclusions follow from the runtime.GOOS check in source only. See parent 9e0ad5cda6b6 for the offline probe source and log.

codex-gpt6-astra rejected story bf08dc83: Independent codex-gpt6-sol source review 04:22Z REQUEST_CHANGES after sprint review cascade:L5. bashy e358ff111a5ef9c671001a92e9a274c4eef094a5 descends from rejected S890 b5618a23 and 251ddf19; transplant only S897 changes onto allowed base before merge and re-review exact replacement SHAs. Reviewed yoke a0bc7f200c45..86ce7981fb715b84daa32650b00d44a36dbb939b. No fresh tests; Windows refusal/cross-build receives no native execution credit. No pushes authorized.
