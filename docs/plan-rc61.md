# Plan: rc.61, MVP (started 2026-12-24)

Owner: "I want 961"; "975 976. have 975 done first so we could dogfood early"; "ok.
prioritize the above list. mvp. less important features move out"; "I want 1/6 done first so we could
test/dogfood using the other sprints" (Team and chat in Today); "the team/today support
is important for non coder bashy users"; on the Team page: "yes come back and release it"; "no starting yet",
"plan only"; on 961: "it is important too". The owner said "yes start" on 2026-12-24. That start covers this work
and a private build on the owner's Mac. The release, a hosted update, quota for a live
comparison and a publication are each asked for on their own.

## In, by priority

| # | What | Stories | Builder |
|---|---|---|---|
| 1 | Team (975): a named agent on request, one team record, steering by rank. Written, not reviewed. Used here on our own agents as soon as the review and its checks pass | d8933f0b0349, cd80c8fc02b3, d1efe87ee2be | none; Claude reviews |
| 2 | Chat with the assistant inside Today (976), right after 1; its contract first. Then a small Team page: who is on the team, what each one does now, a button to add or stop one. All of it for people who never use a terminal | 8167d70847d3, 33373ee3d2a8, 800d7a693c01 | Gemini: the page; Muse: the chat; Team page after them |
| 3 | File loss and wrong results (982), mostly written | 55f7ccc649cc, 23a851449334, 74db363ab9aa, 5a111d8ce21f, 042e66641584, 7c972ed38dea, fb38816864b6, 6cc63a609fd4, 457e5e9fc8dc, 8b2f9be8755f; new: 92bc657ded13; check: acc9bd2e4705 | Gemini: 92bc657ded13 |
| 4 | dhnt-lang (961), all six core stories, the live comparison included; the vocabulary ships off by default | cbb6cdf8a84d, f8237f749bad, 2d9308635d7c, 19f9d323e11d, a3f1b06c29c1, 3803ff8f44a0 | Gemini: S961.1; Muse: S961.2, the secret cases, checked by Claude and zcode; Codex from 2026-12-26 evening: S961.3, S961.4 |
| 5 | Held fixes in the private release notes; the approval fix 70f871886cec needs a hosted update first | none | none; Claude |
| 6 | Red tests (983), the two p1 first | 4beb26f0613b, ace2c1fc5282, a906fb64f16a, 7f9754f5d62b, 25b830c2193f, b6a19b538a68, 6ae4fa360197 | Muse |

**1 and 2 are finished first**: reviewed, checked and in a private build on the owner's
Mac. Only then do 3 to 6 start, and their agents are run through Team and Today: that is
the test of both. S961.1 and S961.2 need no Codex. Whoever tunes the
vocabulary never sees the secret cases. The live comparison runs on the frozen rc.61
candidate, after the owner's yes to its quota; its result, good or bad, does not hold
the release.

Nothing is marked to move out if time runs short; the owner decides then.

## Out of rc.61

| What | Story | Why |
|---|---|---|
| `bashy team init` | a7e706a8fec1 | the team can be set up with the present commands |
| Start page setting | 48ca9bf815a5 | comfort |
| `cp -Pb` always fails | 9252838b0d51 | nothing is lost |
| `ln -f` with a missing source | 0236d14ca4a0 | a certification question, decided with that run |
| The three large studies and the paper | S945.2, .3, .4, .9 | too many sessions for a subscription; the paper needs the owner |
| Backup and restore, install, uninstall | 91506432897d | next release |
| 977, 978, 979, 980, 981 | | later |

## Rules

At most two builders at once, subscriptions only, no paid fallback. Own clones, never
the shared checkout. Root cause on the story and a red-first test before a fix.
Builders send a patch or branch; Claude reviews and merges. Friction found while using
975 or 976 becomes a todo; only one that blocks work is fixed at once.

## Done when

- The stories in "In" meet their acceptance; 975 and 976 ran our own agents, on the work of 3 to 6, before the freeze.
- 961 has a decision for each direction, or "not enough evidence" with the reason.
- One full comparison on the final code (c6da967508ac): no test that passed in rc.60
  fails, by name; the sealed Bash gate is 86/86 in both modes.
