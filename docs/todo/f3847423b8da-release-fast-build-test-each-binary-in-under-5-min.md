---
id: f3847423b8da
kind: task
title: 'release fast: build + test each binary in under 5 minutes (owner goal 12-13); tag to Latest in under 30'
seq: 4366
status: todo
priority: p1
created: 2026-12-14T04:42:46.854409Z
---

12-13 stopped mid-work (owner: stop all agents). WIP saved as a patch on the dev box (~/.bashy/archive/f3847423-fast-dist-wip-20261213.patch: dist CPUs/jobs sized from the host, a distjobs test; 3 files, +72/-12). Size finding: bashy ~82 MB code + 64 MB line table + 46 MB rodata + 20 MB embedded data.

## Seen while releasing rc.61 (2026-12-25)

The build itself took about 11 minutes; the checks after it took over two hours, mostly repeats caused by the scripts:

- `release-publish` needs `GITHUB_TOKEN`; without it, it stops after the local checks. Say so at the start.
- Each system in `release-qa` should run and record its result on its own, so that one failure does not repeat the others.
- A Linux target that answers from Windows ends without a message; name the system that was found.
- The Windows upgrade step needs drive-letter paths (todo b0da2164).
- Keep the compiled parts between releases, and start the sealed build at the freeze, beside the tests.
- Copy only the assets, `release-assets.json` and the receipt from the lane, over several connections.
