---
id: 134af81ad884
kind: task
title: A ready story goes stale after a set time (default 14 days) and returns to todo with 'needs another look'
seq: 4658
status: todo
priority: p2
created: 2026-12-16T07:23:29.90844Z
---

Follow-up from S908.1 (b279b83ee4f2), which shipped ready/submitted and the dispatch gate. Edit-based staleness is in (digest of title+body; todo edit returns to todo; a direct file edit reads as stale at the gate). Not done: age-based staleness as a setting with a shipped default of 14 days (owner rule: process fixes are product settings). Where: yoke/pkg/todo/prepare.go Unprepared/ReadyStale; the flow settings in docs/plan-flow-settings.md.
