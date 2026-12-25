# Plan: rc.61 (proposed, waits for the owner's go)

Owner, 2026-12-24: plan first, include features as in rc.60, "I want 961", and "975
976. have 975 done first so we could dogfood early".
**Nobody starts before the owner says go.** A go for this plan is not a go for the
release, a hosted update, a live quota or a publication; each is asked for on its own.

## What is in

| Part | Sprint | Content |
|---|---|---|
| Feature, first | 975 | Team: ask for a named agent and get a live session; one team to start from |
| Feature | 976 | Today: chat with the assistant, the Team page |
| Feature | 961 | dhnt-lang against English on unseen handoffs: does a short, versioned Bash# sentence get more checked results per token than plain English |
| Fixes | 982 | tools that lose files or give wrong results; most code is written, on branches |
| Green tests | 983 | the tests that fail in the full rc.60 run |
| Held fixes | none | what the private release notes list; the approval fix 70f871886cec needs a hosted update first |

Later, not in rc.61 unless the owner adds it: backup and restore with reliable
install and clean uninstall (91506432897d), clear errors for
unsupported options (981), swarm (977), browser (978), errata (979), git's own test
suite (980).

## Sprint 975 first, used here before the release

A1, A3 and A4 are written and pass their tests on a Mac; they are in the private
release notes, not pushed. To do, in this order:

1. A second reading of that code, then the three judges (chain-of-command,
   agent-identity, shape), then Linux and Windows.
2. A private build with it on the owner's Mac. **From here on our own agents are
   started, steered and released through it**, the rest of rc.61 included. Every
   friction becomes a todo; only one that blocks work is fixed at once. The present
   bashy stays next to it, so going back is one step.
3. A2 (`bashy team init`): first the test defect 10e918f40636, then the command.

Sprint 976 starts when 1 and 2 are done: B1 chat, B2 the page frame, B3 the Team
page, B4 the start page. Its contract comes first; the shaped feed must never read
the chat or send as the person.

## Sprint 961, cut to what answers the question

In: S961.1 to S961.6. Out of rc.61, kept in the backlog: S945.2, S945.3, S945.4 (the
three large studies; they need far more sessions than a subscription gives) and
S945.9 (the paper; it needs the owner's review, and publication its own yes).

| Step | Story | What | Who |
|---|---|---|---|
| 1 | S961.1 cbb6cdf8a84d | why the failed handoffs of Sprint 945 failed; old data only, no live run | Codex |
| 1 | S961.2 f8237f749bad | new, secret test cases; whoever tunes the language never sees them | Muse, checked by Gemini and Claude |
| 2 | S961.3 2d9308635d7c | the small versioned vocabulary, in yoke or bashy; the only part that ships | Codex |
| 3 | S961.4 19f9d323e11d | freeze the comparison and the rule for deciding before any score | Codex, reviewed by Claude |
| 4 | S961.5 a3f1b06c29c1 | the live comparison, both directions, on the frozen rc.61 candidate | after the owner approves its quota |
| 5 | S961.6 3803ff8f44a0 | adopt, keep or not enough evidence, for each direction | Claude; the owner decides |

What ships is off by default. The result, good or bad, does not hold the release:
S961.4 asks for a second run before any default changes. If the quota is too small
for a real answer, the report says "exploratory", as in Sprint 945.

## Order

| When | Builder 1 | Builder 2 | Claude |
|---|---|---|---|
| after the go | Gemini: 10e918f40636, then A2 | Muse: Sprint 983 | second reading and judges of 975, then the private build |
| 975 in use here | Gemini: Sprint 976 | Muse: S961.2, then open rows of 982 | review; pin round of 982 |
| Codex quota is back (2026-12-26, evening Pacific time) | Codex: S961.1, S961.3, S961.4 | Gemini: rest of 976 | review |
| all code in | none | none | one full comparison with rc.60 (c6da967508ac), the sealed Bash gate |
| candidate frozen | S961.5, after the owner's yes to its quota | | ask for the release |

At most two builders at once, subscriptions only, no paid fallback. No agent
reviews its own work. If time runs short, 976 B4 and then B3 move to the next
release; 975 and the file-loss fixes do not.

## Done when

- Sprints 982 and 983 meet their own acceptance.
- No test that passed in rc.60 fails, by name; the sealed Bash gate is 86/86 in both modes.
- 975 and 976 meet their own acceptance, and 975 ran our own agents before the freeze.
- S961.3 passes its tests with the default unchanged, and S961.5 has a result or a
  recorded reason why it did not run.
