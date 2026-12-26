---
id: d3adef1804a3
kind: bug
title: 'outpost ssh exec: a background job started with & in the remote command never runs, with no message'
seq: 1798146084
status: todo
priority: p2
created: 2026-12-26T04:12:55.257115Z
---

Seen 2026-12-25 on rc.61: '(nohup python3 job.py > out.txt 2> err.txt < /dev/null &) ; echo started' prints started, but neither out.txt nor err.txt is created. The same command in the foreground works. Root cause not investigated; it may be bashy's -c exit, not outpost.

**Duplicate of 775b75d158cc** (p0). Reproduced 2026-12-26 without outpost: `bashy -c "( sleep 0.3; echo x > a ) & echo started"` loses the job, 3 of 3. Not an outpost defect.
