# Sprint 967: ready to freeze

Status: MVP cut on 2026-12-23 from Sprints 952, 955 and 957 at the owner's
request. Hosts by role.

## Goal

No known crash or hang in the shell on Windows or macOS, `bashy git` does what
an agent asks or refuses, and the known red tests are green, so a candidate can
be frozen for certification and the next release.

## Stories

Reproduced on bashy `a14e0bb2` and yoke `80b2b106`, except `08ac3811bf5d`, which
was confirmed by reading the engine code.

| Lane | Story | Pri | Pts | Work |
|---|---|---|---|---|
| Shell | `08ac3811bf5d` Windows exit code panic | p0 | 3 | engine; test exit 256 and -196608 |
| Shell | `13b29471a778` macOS process-substitution hang | p0 | 5 | find the cause first, then fix |
| Git | `daf019cd37a0` push origin HEAD | p0 | 1 | wrong branch on the remote, no error |
| Git | `a8190c85415b` commit -m -m | p0 | 1 | fix on branch `review/s952-commit-paragraphs` |
| Git | `8f54451ad1b1`, `15e80f9e7a9a` commit identity, --dry-run | p1 | 2 | fix on branch `fix/15e80f9e-git-commit-dry-run-identity` |
| Git | `7cc5c2430d73`, `355c4e3f6590` log A..B, --grep | p1 | 4 | one change |
| Git | `54a0e7e2ded9` config -f, `cba284585262` remote set-url | p1 | 2 | |
| Git | `f2aec0d572e6` status -uall, --ignored | p1 | 2 | long format only |
| Tests | `8755052159a6`, `e32c42cd8d69` worker's story not submitted | p1 | 4 | same symptom; product or test, settle first |
| Tests | `ce328d78eb31`, `85dbf0335b15` two expectations | p2 | 2 | decide which side is wrong |

The three lanes touch different code and can run side by side. Git and Tests
both change yoke: one pin bump for both, near the end.

## Rules

- Cause recorded on the story before any fix. No skip, no longer timeout, no
  changed expectation without the commit that made it right.
- The shell engine changes only for the two shell stories. Nothing else goes in.
- Each git form is compared with host git: output, exit code and the state of
  the repository, in a scratch repository. A variant that is not served is
  refused with the command to use, never answered wrongly.
- Existing branches are rebased and reviewed, not rewritten.

## Prior art

These are defects, not features: host git's documented behaviour and Bash 5.3
are the reference. No new dependency.

## Checks

Focused tests per story. Once, on the final pins: the sealed Bash gate 86/86 in
both modes by fixture name (`bashy dag test-bash-gate`), the Windows test on a
Windows host, the macOS test on a Mac, the yoke packages touched, one
`internal/agentos` run, and the agent-identity judge if `pkg/bus`,
`pkg/principal` or the front door changed. Module drift clean.

## Not in this sprint

`pull --rebase`, line-ending conversion on checkout, cloning a detached local
repository, `ls-remote --symref`, origin HEAD after a clone, `cat-file` exit
codes, `exec` of bashy with an emptied variable: all in the backlog with their
reasons. No release, no deploy, no formal certification run.
