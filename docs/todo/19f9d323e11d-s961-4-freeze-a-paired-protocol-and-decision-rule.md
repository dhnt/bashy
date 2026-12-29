---
id: 19f9d323e11d
kind: doc
title: S961.4 Freeze a paired protocol and decision rule before scoring
seq: 5110
status: todo
priority: p3
labels:
    - dhnt-lang
created: 2026-12-23T17:01:24.001098Z
depends:
    - f8237f749bad
    - 2d9308635d7c
---

Specify fair concise English, frozen 945 command and revised command arms with equivalent intent, permissions and evidence. Cross both sender directions for each tool:model pair. Pin executable, version, model, prompt, reference, cache and tool policy. Counterbalance order and separate cold from reuse. Predeclare sample size based on meaningful effect, uncertainty by matched situation, correctness margin, minimum worthwhile token saving, stopping and missing-data rules. Primary measure is both agents’ total tokens per verified success including failures and retries. Require preserved correctness and no authority regression. Freeze hashes and review independently before unsealing. If quota cannot support the sample, label the test exploratory.

## Needed before any run (2026-12-24, from the diagnosis in S961.1)

The earlier harness cannot decide the question. The new one needs:

- the same instructions for both arms: defaults, when to ask, what NONE and each ASK field mean, and that a message may itself be a question to pass on;
- no word filter on English; every right answer accepted; free text judged by the facts it must contain;
- the first agent alone sees its facts, the second alone sees its own; the record says whether a needed fact was left out or misread;
- sender and receiver varied separately, not only as a fixed pair;
- a measure that can move: longer work with many handoffs, or message and repair tokens counted apart from the fixed context of each tool.

## Widened (2026-12-24, owner's direction)

The protocol covers the four demonstrations and three arms of `docs/plan-dhnt-lang-case.md`; the sealed sentence cases are the smaller part. The written English procedure is the rival to beat, not the short message.

## Arms changed (2026-12-25, owner's direction)

Two arms. English: long prose that describes the actions. dhnt-lang: a short instruction and a script specific to those actions, questions and reports included, not a bare command. This replaces the three arms named above. Same facts, defaults and tools for both; several handovers per case; tokens for writing, reading, running, repair and asking again counted apart from each tool's fixed context. Improve on practice cases, then one final run on unseen cases; see `docs/plan-dhnt-lang-case.md`. The sealed cases of S961.2 hold single handovers, so longer unseen cases have to be written and sealed by someone else.

2026-12-28 • Deferred at the owner's word, when Sprint 995 was closed for now. Not started again until the owner picks it up. Its priority was p1.
