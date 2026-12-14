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

Root cause (12-13, G1a follow-up lane), per item:
(1) Holder survives a stop. PRODUCT (outpost, Windows). `outpost stop` stops only the daemon pid by design; init (`outpost supervisord`) and its child `bashy supervisord` (the service monitor, whose units run adapter scripts) keep running. On Windows the init's supervisor stops a child with TerminateProcess of that one process (internal/agent/supervisor/signal_windows.go), and Windows never kills descendants: an init stop, an upgrade re-exec or `schtasks /end` orphans the monitor and every unit. The next task run then starts a second monitor beside the orphans (seen: a tree from 12/11 beside a new one). No job object anywhere in outpost. Fix where it lives: the supervisor puts each child in a job object (kill-on-close, breakaway allowed for deliberately detached helpers); stopping a child terminates its job; init exiting for any reason closes the handles and takes the trees down.
(2) Refresh stays "pending" with nothing running. PRODUCT (yoke pkg/src/fetch.go fetchExisting). When a checkout carries a pending-release record, `src fetch` only re-prints "kept ... while it is in use" and never retries the move, though that message names `bashy src fetch` as the way to finish it. Fix: retry the pending upgrade there; report "kept" only when it is in use again.
(3) Flat src/bashy recreated at outpost start. VENUE (mixed versions), no product change. The G1a script installed rc.57 into a temp dir with -NoService, so the host's outpost and its sibling bashy.exe (the runtime that runs the monitor and the units) stayed rc.49. rc.49's adapter dispatch (internal/agentos adapter_dispatch.go adapterSourceFetch) calls rc.49 src.Fetch(home, "bashy") on the old flat layout when no source is found, and it cloned src/bashy at 17:39:07, the second the rc.49 monitor started. rc.57's adapterSourceFetch resolves CheckoutDestination (the new layout). The real upgrade path (install.ps1, default dir) stops outpost with a tree kill, replaces outpost.exe and its sibling bashy.exe, and runs bashy install while nothing runs, so the runtime is rc.57. rc.58 QA must exercise that path, not a temp -NoService install.
Hint: the in-use messages name `bashy outpost stop`, which never frees an adapter script a service unit runs. They should name the service monitor and `bashy service stop <unit>` / restart, after the fixes above.
