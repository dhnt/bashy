# Plan: rc.61 (proposed, waits for the owner's go)

Owner, 2026-12-24: plan first, include features as in rc.60, and "I want 961".
**Nobody starts before the owner says go.** A go for this plan is not a go for the
release, a hosted update, a live quota or a publication; each is asked for on its own.

## What is in

| Part | Sprint | Content |
|---|---|---|
| Feature | 961 | dhnt-lang against English on unseen handoffs: does a short, versioned Bash# sentence get more checked results per token than plain English |
| Fixes | 982 | tools that lose files or give wrong results; most code is written, on branches |
| Green tests | 983 | the tests that fail in the full rc.60 run |
| Held fixes | none | what the private release notes list; the approval fix 70f871886cec needs a hosted update first |

Later, not in rc.61 unless the owner adds it: backup and restore with reliable
install and clean uninstall (91506432897d), Team (975, 976), clear errors for
unsupported options (981), swarm (977), browser (978), errata (979), git's own test
suite (980).

## Sprint 961, cut to what answers the question

In: S961.1 to S961.6. Out of rc.61, kept in the backlog: S945.2, S945.3, S945.4 (the
three large studies; they need far more sessions than a subscription gives) and
S945.9 (the paper; it needs the owner's review, and publication its own yes).

| Step | Story | What | Who |
|---|---|---|---|
| 1 | S961.1 cbb6cdf8a84d | why the failed handoffs of Sprint 945 failed; old data only, no live run | Codex |
| 1 | S961.2 f8237f749bad | new, secret test cases; whoever tunes the language never sees them | Gemini, checked by Muse and Claude |
| 2 | S961.3 2d9308635d7c | the small versioned vocabulary, in yoke or bashy; the only part that ships | Codex |
| 3 | S961.4 19f9d323e11d | freeze the comparison and the rule for deciding before any score | Codex, reviewed by Claude |
| 4 | S961.5 a3f1b06c29c1 | the live comparison, both directions, on the frozen rc.61 candidate | after the owner approves its quota |
| 5 | S961.6 3803ff8f44a0 | adopt, keep or not enough evidence, for each direction | Claude; the owner decides |

What ships is off by default. The result, good or bad, does not hold the release:
S961.4 asks for a second run before any default changes. If the quota is too small
for a real answer, the report says "exploratory", as in Sprint 945.

## Order

1. **Now possible, without Codex:** Muse on Sprint 983, Gemini on S961.2.
2. **After the Codex quota resets (2026-12-26, evening Pacific time):** Codex on
   S961.1, then S961.3 and S961.4. Gemini moves to the open rows of Sprint 982, Muse
   to its Windows check.
3. Claude reviews, joins the branches and runs the full comparison with rc.60
   once, on the final code (c6da967508ac), with the sealed Bash gate.
4. Freeze the candidate, run S961.5 on it, then ask for the release.

At most two builders at once, subscriptions only, no paid fallback. No agent
reviews its own work.

## Done when

- Sprints 982 and 983 meet their own acceptance.
- No test that passed in rc.60 fails, by name; the sealed Bash gate is 86/86 in both modes.
- S961.3 passes its tests with the default unchanged, and S961.5 has a result or a
  recorded reason why it did not run.
