---
id: f3847423b8da
kind: task
title: 'release in 30 minutes (owner 12-13: ''cut the red tape; build them in parallel, only a few min''). rc.58 measured: dist 40-45 min (dag.md dist hardcodes BASHY_BUILD_CPUS=8, tools/release runs 2 build jobs + 4 packaging workers, 300 s per-target budget, on a 32-core gate host), publish+release.yml 15-20 min (3.5 GB upload), QA 25-45 min (3 hosts install from GitHub; Windows over ssh). Do: (1) dist CPUs/jobs from the host (nproc, memory) with a warm cache, all 12 binaries in parallel; (2) QA lanes pull the candidate over the LAN from the gate host and run in parallel with the upload; (3) a lighter Windows qa path. Target: tag to Latest in <30 min.'
seq: 4366
status: todo
priority: p1
created: 2026-12-14T04:42:46.854409Z
---
