---
id: 6b06ddc0b8a6
kind: task
title: 'S851.4 self-repair loop measures: feedback --loop reports captured->filed->queued->merged, post-merge revert rate and recurrence-after-fix rate'
seq: 4215
status: todo
priority: p2
labels:
    - feedback
created: 2026-12-13T03:21:37.502929Z
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
---

Problem: yoke/pkg/feedback/loop.go measureLoop counts intake and decisions (L8) but not whether self-repair works. Without these, later bench-as-fitness or self-improvement loops have no baseline (survey roadmap R4).
Change: extend measureLoop with the funnel captured -> filed -> queued for weave -> merged, the share of agent merges reverted by sdlc postmerge, and the share of fixed todos reopened as recurred-after-fix; --json output carries them.
Acceptance: unit test over fixture events yields the expected counts and rates; empty history prints zeros, not an error.
