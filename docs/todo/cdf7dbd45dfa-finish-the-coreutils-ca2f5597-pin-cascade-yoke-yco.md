---
id: cdf7dbd45dfa
kind: chore
title: 'Finish the coreutils ca2f5597 pin cascade: yoke, ycode, outpost, bashsharp; bash dag-only commit'
seq: 4727
status: done
priority: p2
created: 2026-12-17T07:54:33.242718Z
closed: 2026-12-17T08:21:20.643224Z
---

bashy pins coreutils ca2f5597 (the two empty-symbolic-link conformance fixes). Still on older coreutils commits: yoke, ycode, outpost (12c8c3a2) and bashsharp's two pins (c0650daf). The bash repository's main is one documentation-only commit ahead of the commit bashy pins (dag target test-posix-profile-d). Do the cascade in producer order, then bashy's eight modules and the source pin record, then the workspace gitlinks; 'bashy mod drift' clean is the check. The final certification candidate must be cut after this, since the licensed gate compares bashy's pins with the workspace gitlinks.

Result (2026-12-17): cascade done and pushed. coreutils ca2f5597 is pinned by yoke bdb9cb20, ycode 2ff0a0dd (also bashsharp 1811f1ca), outpost d9258b67, bashsharp 1811f1ca and bashy 606c26b2 (all modules and the source pin record); the workspace gitlinks match and `bashy mod drift` reports nothing stale. Each consumer builds standalone (GOWORK=off); bashsharp's tests pass; the built bashy shows the file fix. Not run: the full test suites of yoke, ycode, outpost and bashy.

Left on purpose: the bash repository's main is one documentation-only commit (a dag target) ahead of the commit everything pins (891ac115). Moving the shell pin would change coreutils and every consumer again for no code change; it moves with the next real shell change.
