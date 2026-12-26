---
id: 972cc34bc450
kind: feature
title: 'Switch bashy over: bundled/ stays, the other examples come from the pinned dhnt/examples'
seq: 1798146051
status: done
priority: p1
created: 2026-12-25T11:09:30.858619Z
assignee: pool-kjfsijgwvmotofsu
sprint: 987
sprint_id: e842fc68-2197-58ad-9825-0418c6a89bfe
sprint_title: 'Examples in their own repository: bundled/ stays with bashy, the rest is fetched when used'
closed: 2026-12-26T11:33:52.901545Z
closed_by: pool-kjfsijgwvmotofsu
---

Owner, 2026-12-25: refactor and extract examples/ into its own repo. Not started; the owner said it is for later.

Measured at the rc.61 candidate: 1588 files, 32 MB, 77 Go modules, 108 folders. Not loose from bashy: examples are embedded in the program (internal/agentos/adapterembed: storefront, professional, club, artisan, household, today, table, desk and more), 23 other Go source files and 50 test files name examples/, and 66 files in bashy and about 99 in the umbrella link to it.

This is a mass change: written plan first, approved by the owner. The plan decides:
1. What ships inside bashy (Today, Table, Desk, the starters) and stays or becomes a versioned dependency, and what is a pure example and moves.
2. How bashy finds an example afterwards (src fetch, find.py, the example guide), offline too, and how an installed older version keeps working.
3. How history is kept, how links and pins move, and the way back.
4. Where the example tests run; their failures do not hold a bashy release (owner, 2026-12-25).
Needs the owner: the name of the new public repository and the yes to create it.
Acceptance: bashy builds, installs and passes its tests without the examples folder; every shipped app still installs and updates; old links lead somewhere.

## Decided with the owner, 2026-12-25

- `dhnt/examples` is public and holds the whole folder with its history (from qiangli/bashy 887ff68d), plus the check-it-twice game. bashy is unchanged so far.
- New folder `bundled/` in bashy for what bashy installs or needs to work: today, desk, apps, defaults, board, toolbox, tray, self-heal, wakeup, outpost-check, outpost-profile, source. These are tested for a release.
- Everything else stays in `dhnt/examples`, is tested there and never holds a bashy release.
- Eleven rarely used launchers move from `optional/` to the examples: karmadactl, kcat, mongosh, mosquitto, rabbitmqadmin, valkey-cli, twilio, snow, sf, m365, gam. The other optional tools stay.
- Every tool stays available by name. The first use sets it up from the source, as `internal/agentos/shipped.go` does now. A release pins one exact commit of `dhnt/examples`, and only names in its index are fetched.
- Go module names stay `github.com/qiangli/bashy/examples/...` until a release accepts both: installed versions trust the shared kit under that name only.
- Customized starters record `examples/<name>` as their origin; an update must follow it to the new place.
- Order: Sprint 986 (Today) first; then the fetch (`bashy src fetch` and `upgrade`, starter upgrades) reads the pinned `dhnt/examples`; then the moves; then the examples tests leave the release.
