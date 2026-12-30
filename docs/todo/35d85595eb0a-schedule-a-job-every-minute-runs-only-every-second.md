---
id: 35d85595eb0a
kind: bug
title: 'schedule: a job every minute runs only every second minute at times'
seq: 1798146272
status: todo
priority: p3
created: 2026-12-29T20:58:20.709271Z
---

Seen 2026-12-29 on Linux: jobs with --every 1m ran 7 times in the first and 5 times in the second part of 15 minutes. The service looks once a minute and sets the next run to exactly one minute after its own look; when the next look comes a few milliseconds earlier, the job waits for another minute and `schedule list` shows it as overdue. Read from pkg/schedule/schedule.go (tickOnceWithProviders, daemon ticker), not yet shown by a test. No job is lost. Wanted: count from the planned time, or look more often than the shortest job.
