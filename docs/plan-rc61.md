# Plan: rc.61, MVP (plan only, not started)

Owner: "I want 961"; "975 976. have 975 done first so we could dogfood early"; "ok.
prioritize the above list. mvp. less important features move out"; "no starting yet",
"plan only". **Nobody starts before the owner says start.** That start covers this work
and a private build on the owner's Mac. The release, a hosted update, quota for a live
comparison and a publication are each asked for on their own.

## In, by priority

| # | What | Stories | Builder |
|---|---|---|---|
| 1 | Team (975): a named agent on request, one team record, steering by rank. Written, not reviewed. Used here on our own agents as soon as the review and its checks pass | d8933f0b0349, cd80c8fc02b3, d1efe87ee2be | none; Claude reviews |
| 2 | File loss and wrong results (982), mostly written | 55f7ccc649cc, 23a851449334, 74db363ab9aa, 5a111d8ce21f, 042e66641584, 7c972ed38dea, fb38816864b6, 6cc63a609fd4, 457e5e9fc8dc, 8b2f9be8755f; new: 92bc657ded13; check: acc9bd2e4705 | Gemini: 92bc657ded13 |
| 3 | Held fixes in the private release notes; the approval fix 70f871886cec needs a hosted update first | none | none; Claude |
| 4 | Red tests (983), the two p1 first | 4beb26f0613b, ace2c1fc5282, a906fb64f16a, 7f9754f5d62b, 25b830c2193f, b6a19b538a68, 6ae4fa360197 | Muse |
| 5 | Chat with the assistant inside Today (976), after 1 is in use | 8167d70847d3, 33373ee3d2a8 | Gemini |
| 6 | dhnt-lang (961) up to the frozen comparison; the vocabulary ships off by default | cbb6cdf8a84d, f8237f749bad, 2d9308635d7c, 19f9d323e11d | Codex from 2026-12-26 evening; Muse writes the secret cases |

If time runs short, 6 goes first, then 5. 1 to 4 do not move.

## Out of rc.61

| What | Story | Why |
|---|---|---|
| `bashy team init` | a7e706a8fec1 | the team can be set up with the present commands |
| Team page | 800d7a693c01 | the `bashy team` commands do the same |
| Start page setting | 48ca9bf815a5 | comfort |
| `cp -Pb` always fails | 9252838b0d51 | nothing is lost |
| `ln -f` with a missing source | 0236d14ca4a0 | a certification question, decided with that run |
| The live comparison and its decision (961) | a3f1b06c29c1, 3803ff8f44a0 | right after the release, on the released build, with the owner's yes to the quota |
| The three large studies and the paper | S945.2, .3, .4, .9 | too many sessions for a subscription; the paper needs the owner |
| Backup and restore, install, uninstall | 91506432897d | next release |
| 977, 978, 979, 980, 981 | | later |

## Rules

At most two builders at once, subscriptions only, no paid fallback. Own clones, never
the shared checkout. Root cause on the story and a red-first test before a fix.
Builders send a patch or branch; Claude reviews and merges. Friction found while using
975 becomes a todo; only one that blocks work is fixed at once.

## Done when

- The stories in "In" meet their acceptance; 975 ran our own agents before the freeze.
- One full comparison on the final code (c6da967508ac): no test that passed in rc.60
  fails, by name; the sealed Bash gate is 86/86 in both modes.
