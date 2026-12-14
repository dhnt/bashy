---
id: 80eb1f4cd7a1
kind: bug
title: 'Windows: outpost stop / task end leaves the bashy supervisord tree (otel serve) running and holding src checkout files; the in-use hint names a stop that does not free it'
seq: 4353
status: todo
priority: p1
labels:
    - outpost
    - windows
    - src
created: 2026-12-14T01:40:15.633349Z
---

Found in rc.57 QA on the Windows QA host (outpost running, legacy flat src/bashy at the rc.49 commit). Evidence: after 'bashy outpost stop' and then 'schtasks /end /tn outpost' (0 outpost.exe), 'bashy src fetch bashy' still exits 0 with 'kept at 92fb232fbf65 while it is in use'. Holder: 'bashy.exe supervisord' (orphaned, parent = the old outpost supervisord) -> 'bashy.exe otel serve' -> 'bashy.exe --bashsharp <home>/.bashy/src/bashy/optional/otel/otel.bsh serve', which holds otel.bsh open. 'bashy supervisord stop' is refused on rc.49 (exit 2: supervisord takes no operands). What freed it: 'taskkill /PID <bashy supervisord pid> /T /F' with the outpost task ended; the next 'src fetch bashy' (rc.57) exit 0 moved the checkout to src/github.com/qiangli/bashy (pristine at the old commit; refresh to the release still reported pending). After 'schtasks /run /tn outpost' a new flat src/bashy appeared (a dirty checkout at an older bashy commit) and the next fetch exits 1: 'cannot move ... destination already exists and differs'. Fix direction: a job object or tree kill on Windows outpost stop (the supervisord tree and its children), and an in-use hint that names the actual holder process and the command that frees it; check what recreates the flat checkout at outpost start.
