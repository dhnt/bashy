---
id: 0afcbaab368a
kind: feature
title: 'S870.1: quota on the fleet reading'
seq: 4414
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T17:41:28.635998Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:57:57.422031Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md. Repo: yoke.
Problem: the fleet reading lists idle agents without their account quota, so a dispatch decision cannot see which quota is about to be lost.
Behavior: CollectFleetResources (yoke/pkg/resources/fleet.go) joins each idle agent with its account's QuotaRow and AccountForecast (yoke/pkg/llmbudget): lane, headroom, reset time, expiring surplus (quota the forecast says is unused at reset), suggested workers. Unknown stays unknown; nothing is guessed.
Tests: fixture quota rows appear on the right agents; an agent with no quota row is reported as unmeasured; existing fleet fixtures unchanged.
