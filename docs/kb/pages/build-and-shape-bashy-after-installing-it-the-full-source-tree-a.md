---
id: 01a29643-8dcf-7537-b5e1-5da0683f48b5
seq: 95
form: page
type: runbook
title: 'Build and shape bashy after installing it: the full source tree and the bashy src route'
description: 'Gives the two routes from an installed bashy to one you built or changed: clone, bootstrap, dag build and dag install for the whole tree; bashy src fetch, branch, gated local PR, patch and upgrade for shaping your own copy. WHEN setting up a new dev machine, building bashy from source, changing a bashy command, or contributing a change upstream (keywords: bootstrap.sh, dag build, build-host, dag install, src fetch, src branch, src pr open, src patch export, src upgrade, Signed-off-by)'
tags:
    - build
    - shaping
    - contributing
    - src
    - install
status: candidate
source:
    tool: claude
created: "2026-12-21T01:42:19Z"
---

Two routes lead from an installed bashy to a bashy you built or changed
yourself. Pick by what you are doing: maintaining the whole source tree, or
shaping your own copy of one repository.

## Route 1: the full source tree (maintainers, a new dev machine)

```bash
git clone https://github.com/dhnt/bashy.git
cd bashy && script/bootstrap.sh     # submodules at their pins, plus git hooks
cd bashy                            # the bashy submodule
bashy dag build                     # builds bin/bash and bin/bashy
bashy dag install                   # installs the pair into the user bin
```

- The installed bashy supplies the Go toolchain (`bashy go`); nothing else
  is installed first.
- `bashy dag build-host` adds the container, LLM and observability engines.
  It is Unix only and much larger; the default `build` is the lean
  cross-platform binary.
- The installer (`bashy dag install`) refuses a binary that lacks the full
  command surface, so a lean or stale build cannot replace a working bashy.
  The target folder is `$DHNT_BIN_DIR`, default `~/.local/bin`.
- `bashy dag test` runs the test suite. On a machine with limited
  resources, run heavy suites on a test host you have instead.
- The task definitions are in `dag.md` of the bashy submodule; read a task
  there before relying on it.

## Route 2: shape your own copy in the bashy home (everyone)

dhnt/bashy is shapeware, and every contributor uses the same steps. The
agent does them; the person answers go or no-go.

1. `bashy src show CMD` names the repository a command lives in.
   `bashy src fetch [REPO]` pins that repository at the release commit under
   `$BASHY_HOME/src/` (default repository: yoke).
2. `bashy src branch REPO NAME` creates a topic branch on top of the
   pristine one.
3. `bashy src pr open REPO BRANCH --title T --test CMD` opens a gated local
   PR that proves the change; `bashy src pr merge ID` merges it.
4. `bashy src status` and `bashy src diff REPO` show the state;
   `bashy src revert REPO` returns to pristine.
5. To propose it upstream, with the person's go: export the reviewed patch
   (`bashy src patch export ID`), build a branch from it in a separate
   folder of the person's public fork, and open a pull request. Each commit
   carries a `Signed-off-by:` line. The bashy home has no push remote to the
   fork; nothing is pushed on its own.
6. After the release, `bashy src upgrade REPO COMMIT` moves the tree forward
   and the local diff for that change disappears.

Private apps live under `$BASHY_HOME/src` too and never leave it.

## Traps

- Never replace the bashy binary that is running your shell while it runs;
  build into `bin/` and install through `bashy dag install`.
- The `bashy src` help text mentions `src run` to execute the local state.
  On one install (2026-12-20) it answered "unknown command". Treat running
  the shaped binary through `src run` as unverified; check
  `bashy src --help` on the install at hand.
- A change inside a submodule is committed and pushed there first; the
  superproject then records the new pin. A commit at the root alone commits
  only the pointer.
