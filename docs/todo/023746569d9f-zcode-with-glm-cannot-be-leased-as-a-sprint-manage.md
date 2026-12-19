---
id: 023746569d9f
kind: bug
title: zcode with GLM cannot be leased as a sprint manager on the dev box; --vendor falls back to another vendor in silence
seq: 4881
status: done
priority: p1
created: 2026-12-19T08:50:41.533167Z
assignee: pool-br2ievtufh4xvunt
points: 3
closed: 2026-12-19T09:39:24.011356Z
---

Owner, 2026-12-19: use zcode with GLM as the manager of Sprint 933; if it does not work, have agy or muse fix it first.

Reproduced on the dev box on 2026-12-19 by the supervisor:
- `bashy agent verify zcode-glm-5.3` fails: "tool zcode: not installed: zcode is not on PATH". The tool is a managed install built from pinned source on first launch (`yoke/pkg/agentlaunch/managed.go`, `ensureZcodeSource`), so this check may be a false negative. Not yet launched once on this host: no zcode folder in the tools cache.
- `bashy tools install zcode` fails: "cannot find source binary for tool "zcode" on PATH; specify --source". It pins a binary that already exists and does not fetch the declared managed source.
- `bashy sprint handoff N --to zcode-glm-5.3 --yolo` is refused: "--yolo requires a pool band lease".
- The pool has no zcode binding (the pool settings list codex, claude, muse and agy). `bashy sprint handoff N --to band:L4 --vendor zcode --yolo` did NOT refuse: it silently leased an agy seat.
- No stored key was found by name for the tool's `ZCODE_API_KEY`; not checked further.

Wanted, in this order, smallest change each:
1. On this host a zcode-glm-5.3 seat can be leased from the pool and answers a one-line prompt: the managed build completes, the key resolves, the pool binding is enabled. Say on the thread exactly what was changed on the host.
2. `--vendor NAME` with no enabled binding for that vendor refuses, and names the command that enables it. It never leases another vendor. Contract first on the chain-of-command surface if the handoff's vendor choice is asserted there; otherwise a unit test.
3. `bashy agent verify` and `bashy tools install` tell the truth for a managed tool, or are filed as todos with the evidence if either is more than a few lines.

A missing or invalid key is a credential question for the owner: stop and ask through `bashy approve request`; do not look for a key elsewhere.

Tests decide for 1 and 3. Part 2 is reviewed by the supervisor (it decides which vendor runs unattended).

Root causes (classified 2026-12-19):
- Product defect 1 (`yoke/pkg/resources/agent_pool.go:60`, `yoke/pkg/fleet/active.go:44`): `OpenAgentPool` gates pool candidates on `cat.AgentActive(a)`, whose `ModelActive` checks only `secrets.GrantAgentKey(os.Environ(), m.APIKeyRef)` and never consults `secrets.ResolveAgentKey` (`secrets.map` -> vault / offline cache). In any scrubbed agent environment or shell without `ZAI_API_KEY` pre-exported, `zcode-glm-5.3` is marked inactive and skipped by `fleet pool bind` and `OpenAgentPool`, even though `secrets.map` binds `ZAI_API_KEY` to a valid vault key.
- Product defect 2 (`yoke/pkg/chat/chat.go:578,762`, `yoke/pkg/chat/interact.go:478`): `zcode` is both a managed tool (`ManagedTool != nil`) and setup-wrapped (`SetupWrapped != ""`, `l.Tool = bashy`, `l.Args = ["--bashsharp", "-c", ..., zcodeBuildPath, ...]`). `chat.Launch` dropped `SetupWrapped` and all three `chat` launch paths (`execRunner.Run`, `agentCommand`, `interactiveBinary`) unconditionally replaced `argv[0]` with `EnsureManaged`'s returned `zcode` binary path, executing `zcode --bashsharp -c ...` (`Unknown option '--bashsharp'`).
- Product defect 3 (`yoke/pkg/fleet/baseline/tools/zcode.yaml:30`): `steer_exec: zcode --mode yolo` omits `--no-color`. In `zcode` 0.18.0 (`apps/zcode-cli/packages/tui/src/app-view.tsx:184`, `animateEmptyLogo: !props.options.noColor`), the empty-screen logo shimmers continuously at ~20 FPS unless `--no-color` is passed, preventing `poolStartup`'s 1200ms quiet check (`yoke/pkg/resources/agent_pool.go:205`) from ever settling (`waiting for steerable pool-...: context deadline exceeded`).
- Product defect 4 (`yoke/pkg/agentpool/lease.go:97`): `Pool.Lease` iterated `for pass, vendor := range []string{r.Vendor, ""}`, clearing `vendor` to `""` on pass 1 and silently leasing another vendor when no enabled binding matched `r.Vendor` (or when `r.Vendor` had no capacity), instead of refusing and naming `bashy fleet pool bind`.
