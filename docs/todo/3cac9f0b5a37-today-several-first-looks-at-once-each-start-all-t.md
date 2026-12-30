---
id: 3cac9f0b5a37
kind: bug
title: 'Today: several first looks at once each start all their reads'
seq: 1798146273
status: todo
priority: p2
created: 2026-12-29T21:02:44.950604Z
---

Measured 2026-12-29 on a larger Windows computer, own processes of one ordinary account, one sample a second: setup alone 1.8 GiB; five `bashy today --json` in the same second right after setup 5.4 GiB for 2 seconds (90 processes); while the first views are built 3.9 GiB for a short time. Each Today starts about 16 reads at once, about 90 MB each. A computer with 8 GB was not tested.
Wanted: a second look waits for the reads of the first one, or takes the saved result, so that five looks cost about as much as one; fewer reads at once on a small computer.
The build queue of 11a60980 covers the builds that make the 3.9 GiB: at that moment two linkers used 2.6 GiB, one for each of the two places in the queue. With less than 8 GiB of memory free there is one place, and the build itself runs narrower. Read from adapter_build.go and the samples; not run on Windows with 8 GB. On Linux with 4 GB it worked.
