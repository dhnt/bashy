---
id: 989d055fcbf0
kind: bug
title: bashy/optional/go.mod lags root yoke pin for managed codex (0.171.0 vs 0.177.4)
seq: 4587
status: todo
priority: p2
created: 2026-12-16T00:21:24.556828Z
---

Observed during S897 e8cacc28a0f1 at bashy e288c1f29962 (which pins yoke 1449f1a5e218 in root go.mod, managed codex 0.177.4): bashy/optional/go.mod still pins yoke v0.0.0-20261214121345-58eae45cb351, so the standalone optional/codex adapter (bashy codex -- --version) resolves managed codex 0.171.0 while governed in-binary launchers (agent verify --live, chat, weave, delegate) resolve managed codex 0.177.4. Sync bashy/optional/go.mod with root go.mod when re-pinning managed tools.

Residual drift recorded by Sprint 899 (2026-12-16, release manager pool-zybbaukc7p6qcy7b, steward MB19029). `bashy mod drift` over a private set of origin heads, with bashy at 735d0ad1: every bashy pin is in sync. 13 stale pins remain in other modules:
- outpost -> bash 5f1d5131, yoke a10be4c4, yoke/pkg/core c74e50dc, llmgw dc8e2bfc, provider c74e50dc. dist builds outpost as its own module (tools/release/dist.go:1037), so the shipped outpost carries these.
- ycode -> bashsharp 607b13dd, bash 5f1d5131, yoke (+core/llmgw/provider) 1e7b2f11.
- bashsharp -> bash 5f1d5131; coreutils -> bash c5a33980.
- bashy custom/go.mod -> yoke 58eae45c (optional/go.mod was fixed at 62ad1c7f).

A full refresh is a 6-repo cascade: coreutils, yoke, bashsharp, outpost, ycode, bashy. It was started and then cancelled by the steward. Step 1 (coreutils b564dfe4, parent 3fa704f4) is NOT pushed. Independent review asked for TestDdNormalPathResetsExitSignal (code=130, failed once, candidate only) to be explained first. Facts so far: the dd test binaries differ (bash packages are in the dd test deps). The ordered dd package passed 40/40 on both base and candidate. The cause is unexplained; the classification is provisional.
