---
id: 325580cb0705
kind: bug
title: S911.2 The pool counts reclaimable memory on macOS; today it sees 0.1 GB free while the system reports 63% free and refuses workers
seq: 4674
status: done
priority: p0
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-16T09:37:29.878909Z
assignee: pool-uutofijaoeso56py
sprint: 911
sprint_id: bca30ea6-84fe-512e-9654-441794fd6b78
sprint_title: A phone request whose answer is large returns a trimmed answer, and the outpost keeps serving
closed: 2026-12-16T09:55:01.914952Z
closed_by: claude-fable5.2
---

Measured 2026-12-16 on the dev box (24 GB): the pool reported 'no L4 capacity: limited by available CPU, memory or disk' and a cap of 0 repeatedly through the day, while vm_stat showed 0.1 GB free, 7.9 GB inactive, and memory_pressure 'System-wide memory free percentage: 63%'. Root cause: yoke/pkg/resources/sys_darwin.go:85 sums only vm.page_free_count and vm.page_speculative_count; on macOS inactive and purgeable pages are reclaimable and the free count is always small. Effect: handoffs were refused all day on a machine with room; the assistant mistook it for real memory pressure. Fix: count available memory the way the system does (free + speculative + inactive + purgeable, or the kernel's memory pressure level), keep the per-seat requirement; the refusal names which of CPU, memory or disk is short and the measured figures. Check the Linux and Windows measures use available, not free. Stopgap applied on the dev box: memory_bytes per seat set to 8 MB in the pool settings; restore 512 MB when this lands.
