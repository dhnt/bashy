# Sprint 948 plan: bashy self-build under bashy

Date: 2026-12-21. Status: backlog, plan only. Sprint uuid
`6b691ac5-3c0f-59b0-8cac-4be344d2a4a7` (the number is local to the machine
that filed it). Filed at the owner's request after a supervised build of
bashy from source on the new dev machine, run with bashy as the only shell.

## Goal

On a fresh machine, bootstrapping, building and installing bashy all work
under bashy. Every step exits 0, the bashy home source is never left stale,
and there are no spurious warnings.

## Stories

| Story | Pri | Owner | Repos | Proof |
|---|---|---|---|---|
| `c1e46467` native `git submodule status` (last line of `script/bootstrap.sh`) | p0 | supervisor (fixed: yoke 23328738, bashy c8f18893) | yoke, bashy | `script/bootstrap.sh` rc=0 under bashy; `submodule status` (also `--recursive`) and `describe --tags/--all/--always` identical to host git 2.50.1 on the new machine |
| `68951806` `bashy dag install` moves the bashy home source back to an older release | p1 | supervisor | bashy | a test: an install run by an older stamped bashy does not move `pristine` to an ancestor |
| `514a5aca` a bashy git command ended by a closed pipe (exit 141) prints a shaping recommendation | p2 | claude-opus5.5 | bashy (recommendation hook) | a test: `git ls-tree ... \| head -1` prints nothing extra on stderr |
| `9812913c` `dag install` prints `effect cap: ... "go-product.sh" needs unknown` for build-bash | p2 | claude-opus5.5 | bashy or yoke (dag effect classifier) | a test that runs the effect check on build-bash and finds no unknown |

Each fix starts from its recorded root cause, and each comes with a test
against the real tool's behaviour where there is one.

## Venue and limits

- Unit tests run on the dev box. No heavy suites, containers or VMs.
- Each fix is committed and pushed in its submodule, then the umbrella
  pins are bumped.
- Confirmation is a rerun of `script/bootstrap.sh` and `bashy dag install`
  under bashy on the new machine.

## Non-goals

Other `git submodule` forms (`sync` and the rest), and the `describe` flags
not yet served (`--long`, `--abbrev`, `--contains`, `--dirty`, `--match`).
Each would be its own todo if a caller needs it.
