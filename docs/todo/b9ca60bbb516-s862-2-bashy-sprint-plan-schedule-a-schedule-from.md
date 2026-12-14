---
id: b9ca60bbb516
kind: feature
title: 'S862.2 bashy sprint plan --schedule: a schedule from dependencies and measured durations (MVP)'
seq: 4321
status: done
priority: p1
created: 2026-12-13T18:12:34.184948Z
assignee: codex-s862
sprint: 862
sprint_id: 916e2371-8dcd-5f78-8321-1f15f71957df
sprint_title: 'Measured scheduling: otel-timed stories and shared resources, a schedule from the dependency graph, and a sprint-manager eval'
closed: 2026-12-14T14:31:05.915357Z
closed_by: codex-s862
---

Problem: a conductor decides order and parallelism by feel. Sprint 849 serialized independent stories for hours while one gate host was the true limit.

What bashy needs to do (MVP):
1. Dependencies as data: a story may list the stories it waits for ('depends' in the story record; 'bashy todo edit ID --depends ID,...'). No field means independent. Nothing is required of a project that does not use it.
2. 'bashy sprint plan N --schedule [--agents K] [--json]': reads the stories, their sizes, the dependencies, the durations from S862.1 (p50 for the plan, p90 for the risk line) and the capacity of each resource a story needs. Prints: the critical path; the lower bound, the largest of (longest dependency chain, total work divided by agents, load on the busiest resource); the useful agent count; and one resource-feasible parallel schedule by critical-path-first list scheduling.
3. Every number names its source: measured (runs, p50, p90) or 'no history, closest: KEY'. A plan built mostly on missing history says so on its first line.
4. Data out (CLI and the generic command tool); a view is shaped by the person.

Out of this story (todo filed): an exact solver, split advice, replanning on an event.

Tests: a fixed graph with fixture durations gives the known critical path, bound and a valid schedule (no dependency broken, no resource over capacity); no history is reported, never guessed; a cycle in 'depends' is refused with the fix.
