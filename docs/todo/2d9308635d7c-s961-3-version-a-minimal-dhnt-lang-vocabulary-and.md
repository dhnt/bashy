---
id: 2d9308635d7c
kind: feature
title: S961.3 Version a minimal dhnt-lang vocabulary and test safe evolution
seq: 5109
status: todo
priority: p3
labels:
    - dhnt-lang
created: 2026-12-23T17:01:23.138964Z
depends:
    - cbb6cdf8a84d
---

Using development cases only, choose changes from the failure matrix. Keep skill prose open to any language. Define the executable subset with Bashy verbs, typed entities, arguments and modifiers. Exercise vocabulary CRUD, exact expansion, version negotiation, explicit clarification on unknown or conflicting meanings and rollback. Test teaching a fresh agent from a shared catalog without expanding permissions. Measure cold and reused reference cost, including learning overhead. Freeze candidate and tests by hash. Implementation stays in Bashy or Yoke.

## Narrowed (2026-12-24, owner's direction)

The object is the skill-script, not a new vocabulary: see `docs/plan-dhnt-lang-case.md`. Done when four skill-scripts exist, one for each demonstration (supervision, coordination, collaboration, cooperation), each with its contract, its limit and a check by a program, plus the same procedure in English; and a dry run with scripted agents passes with no quota used. Vocabulary changes only where one of the four needs them.

## Messages are skill-scripts (2026-12-25, owner's direction)

Bash# is a script as well as a skill. Instructions, questions, reports and corrections carry prose and script together, compared with pure English prose. Settle the message rules listed in `docs/plan-dhnt-lang-case.md` (a question is a message with a defined answer; unstated defaults are asked for; when a script may run without waking a model) and give one tested example of each of the four kinds. Test self-evolution with a gap in the shared rules, first with scripted agents.

2026-12-28 • Deferred at the owner's word, when Sprint 995 was closed for now. Not started again until the owner picks it up. Its priority was p1.
