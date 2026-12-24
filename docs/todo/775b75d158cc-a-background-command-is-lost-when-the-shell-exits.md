---
id: 775b75d158cc
kind: bug
title: A background command is lost when the shell exits right after it (nohup P, PATH or quoted name, groups, lists, pipes)
seq: 5240
status: todo
priority: p0
labels:
    - engine
created: 2026-12-24T20:05:21.61461Z
---

**Defect.** `bashy -c 'CMD & echo x'` loses the background command when the shell exits right after it. Nothing is printed and the status is 0. GNU Bash always runs it.

**Measured** (macOS, 10 runs each, a marker file as proof; rc.59 fbace1c4 and the rc.60 candidate b2348b7f give the same numbers, so it is not new in rc.60; GNU Bash 3.2 on the same machine: 10 of 10 in every row):

- 0 of 10: `nohup /usr/bin/touch M >/dev/null 2>&1 &`, `touch M &`, `"/usr/bin/touch" M &`, `$x M &`, `( ... ) &`, `{ ...; } &`, `a && b &`, `a | b &`; also with `disown` or `exit 0` after it.
- 10 of 10: `/usr/bin/touch M &` (a literal full path), also with quoted arguments or `A=1` in front.

The supervisor repeated it with the published rc.59 and the sealed rc.60 packages on macOS: the same in both, and a script file loses the job too.

Not measured yet: Linux and Windows (hosts in use by the release). The probe is a small sh script; its rows are the ones above.

**Way round** (10 of 10 on macOS): end with `wait`, or start the program by its literal full path. `nohup P &` needs the full path of nohup itself (`/usr/bin/nohup P &`); a full path for P alone does not help.

**Cause, read in the engine at 709d021b.** `interp/runner.go`: `waitForExternalLaunch` and `detachOnExit` are set only through `isLiteralExternalCallStmt` / `isExternalProcessCallStmt`, that is for one simple command whose name is a single unquoted literal served by an operating-system process. Every other job runs inside the shell process and ends with it.

**Why it matters.** `ssh host 'nohup server & '` and an agent's `bashy -c '... &'` report success and start nothing.

**Done when** every row above runs 10 of 10 on macOS and Linux with a test per row, the shell still returns at once (it must not wait for the job to finish), and the Bash 5.3 gate stays 86/86 in both modes. Compare with GNU Bash only through the pinned 5.3 route.

**Ways to fix (no code yet; first engine work after the release).**

1. *Widen the literal test*: decide after expansion, so quoted, `$x` and PATH names that are real programs get the launch wait and outlive the shell; `nohup` by name must start a real process too. Small. Risk: the shell may wait up to 1 s at `&` where it does not today; does nothing for groups, lists, pipes and in-process tools.
2. *Wait at exit for jobs that run inside the shell*: simple and loses nothing. Risk: the shell no longer returns at once; `{ server; } &` would hang every caller, so it is wrong as a general rule.
3. *Run such a job in its own process*, as GNU Bash does with fork: the only complete way for groups, lists and pipes. Risk: Go cannot fork, so variables, functions, options, traps and open files must be handed to a new bashy; `$!`, `wait`, `jobs` and signals must follow that process; about 0.1 s start per job.

Suggestion: 1 first, then 3 for the rest; not 2.
