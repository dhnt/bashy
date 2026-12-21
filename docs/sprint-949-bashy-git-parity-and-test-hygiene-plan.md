# Sprint 949 plan: bashy git parity and test hygiene

Date: 2026-12-21. Sprint uuid `7e0fbd93-9fbf-5b20-b440-2b5b9391be31` (the
number is local to the machine that filed it). Filed from the findings of
the cloudbox clone and the `git config --get-all` fix. The story list below
is the one after the 2026-12-21 triage and consolidation. This page only
restates the card and its stories so the card can carry a plan reference;
it adds no plan of its own.

## Goal

Agents use bashy git with the flags real git documents, and the git and
agentos suites give the same verdict in every venue.

## Acceptance (from the card)

Each story is closed with its root cause recorded and a test against host
git behaviour, or with a venue fix and its evidence. No new failures in
yoke `./git` or bashy `internal/agentos` against the recorded baseline:
yoke 8f5ac2ea (pathspec test 6/30 flaky), bashy f2e1c951 (64 agentos
failures inside a live agent session).

## Stories

| Story | Pri | What |
|---|---|---|
| `0ddbe5a9` | p0 | `git checkout -- FILE` restores the file from the index |
| `3bbc62b7` | p0 | bashy git parity, one acceptance line per form: `diff`, `status <pathspec>`, `branch --contains`, config scope, `show -s --format` (consolidated from 9864d15b, 472edbb7, decd1287, 0c9a6a50) |
| `4fb11a04` | p0 | `bashy mod` runs the `bashy go` toolchain, reads nested modules outside go.work, and `--only` covers nested modules |
| `2c0c0c11` | p1 | bashy `internal/agentos` suite is hermetic inside a live agent session |
| `8afa34b9` | p1 | `TestClassSectionsTaxonomy`: featured has 36 commands, want 35 |
| `b6a65eba` | p1 | yoke `TestNativeCommitPathspecMatchesHostGit` is flaky (holds a8947f75) |
| `d38d9beb` | p1 | `gh auth setup-git` pins the credential helper to a versioned bashy cache path |
| `4751f0e5` | p0 | `git switch -c BRANCH` is served natively; while it is not, the refusal exits non-zero so a script stops before committing (added 2026-12-21) |
| `e4425d5f` | p1 | `git clone` of a private HTTPS repository asks the configured git credential helper, as `ls-remote` (via host git) already does (added 2026-12-21) |
| `378d873f` | p0 | `bashy stat -c '%A'` gives GNU's permission string instead of refusing the directive (added 2026-12-21) |
| `ffc83a57` | p2 | yoke `TestHandlerFeedbackPreservesCommandResult` expects one outbox file, but capture writes a `.json` and a `.local` marker |

## How it runs

Code stories go on `review/<story>` branches with a REVIEW line. The
supervisor reviews, runs the gate-host tests and accepts. Pins move under
the `pin-bump-yoke` claim, one bump at a time.
