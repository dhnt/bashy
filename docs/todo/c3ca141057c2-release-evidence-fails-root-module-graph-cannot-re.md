---
id: c3ca141057c2
kind: task
title: 'Release evidence fails: root module graph cannot resolve bashy/custom'
seq: 1798146101
status: done
created: 2026-12-26T21:06:31.238827Z
assignee: pool-kjfsijgwvmotofsu
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:19:12.604082Z
closed_by: pool-kjfsijgwvmotofsu
---

Root cause (product, build metadata): S990.3 step b, bashy f16e89c15, moved 14 adapters from optional/ to yoke/. yoke/go.mod now requires github.com/qiangli/bashy/custom v0.0.0-0001 with 'replace => ../custom'. Go ignores a dependency's replace, and the root requires bashy/yoke, so 'go list -mod=readonly -m -json all' at the root fails and tools/release/evidence.go CollectReceipt cannot build the evidence. Builds stay green because no package of custom is linked. Fix: the same replace in the root go.mod. Test: TestRootModuleGraphResolves, red before, green after. The bashy binary is byte-identical before and after (macOS arm64, Linux amd64, Windows amd64; -trimpath, -buildvcs=false). optional/go.mod no longer exists. Same failure, outside the release evidence, not changed: bashy/yoke (yoke/pkg/oci) and bundled/source (yoke/pkg/provider).
