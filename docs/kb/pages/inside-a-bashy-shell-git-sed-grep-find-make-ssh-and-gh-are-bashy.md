---
id: 01a2933c-6321-73c4-b407-1b3cfb37ccfe
seq: 75
form: page
type: gotcha
title: 'Inside a bashy shell, git, sed, grep, find, make, ssh and gh are bashy''s own: gaps and workarounds'
description: 'Lists the commands that bashy serves in-process in place of the host tools, the flags each one refused when recorded, and how to reach the host tool. WHEN a familiar command fails with "not served by the native git engine", "needs host Git", an unknown flag, "command not found" for a builtin, or a script written for macOS or GNU tools breaks under bashy (keywords: git, sed -i, grep, find -quit, make, ssh, gh --json, command -v, strict POSIX, PATH, shim)'
tags:
    - shell
    - git
    - applets
    - coreutils
    - posix
    - path
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# Inside a bashy shell, common commands are bashy's own

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Where bashy is the shell (an agent tool shell, a Bash# script, the bashy build image), many
command names resolve to bashy built-ins, in-process applets or shims, not to the host tools.
They follow GNU semantics for the flags they implement and fail loudly on a flag they lack.
A refused flag that the real tool documents is a product defect: file it (`bashy todo add`),
then use a workaround below to get unblocked.

## Which names are shadowed

- In an agent tool shell `make`, `git`, `sh`, `ps` and `conform` resolve to bashy built-ins or
  shims, not the host tools.
- `ssh`, `gh`, `sed`, `grep`, `find`, `curl`, `ollama` and `timeout` are bashy's as well.
- Inside a vendor agent session `grep` and `stat` may be the host tool's or the agent tool's
  own variants. For filters and cleanup where the exact behaviour matters, call
  `/usr/bin/grep`, `/usr/bin/find`, `/usr/bin/stat`.

## git (the pure-Go engine)

- The built-in `git` refused `git show`, `git diff`, `git status -sb` and `fetch -q` with
  "not served by the native git engine". It also lacked `ls-remote` over ssh.
- `bashy git commit` has no `-F`. Use the system git for `commit -F`.
- Native `bashy git` silently falls back to a host git when one is on PATH. A flag the
  native engine lacks therefore fails only where no git binary exists, with
  `git: "log" needs host Git`. Check new git usage with no git on PATH.
- The built-in shadows the host tool inside Bash# scripts too. Call the host binary by path
  (`/usr/bin/git`) for review and push work. In a Bash# script resolve host tools
  explicitly, for example through a `host_tool()` helper (todo 0e3b6769).

## gh

- Where bashy is the shell, `gh` is wrapped by bashy and rejects `--json`.
- Call the real `gh` binary by absolute path until the adapter accepts the flag.

## sed, grep, find

- bashy's `sed` is GNU-style. `sed -i ''` (the BSD spelling) fails. Use `sed -i` with no
  empty argument.
- `find -delete` also differs from the BSD behaviour. Test before relying on it.
- bashy's `find` applet rejected `-quit` (todo 790c57b4).
- bashy's grep had gaps: no `\b`, it rejected `^\+` patterns, and the pure-Go grep lacked
  `-a`. A gate script that depends on these should pin `/usr/bin/grep` and fail closed.
- bashy `jq` lacked `--arg` on 2026-11-13. Check before relying on it.

## make

- Under bashy, `make` is bashy's own POSIX make. It rejects GNU flags, so make-based
  drivers fail in the official build image.
- Use `bashy dag <target>` with a `dag.md`, or call `/usr/bin/make` on a host that has it.

## ssh

- Inside a bashy shell `ssh` is bashy's own front end. It dropped the remote command on one
  route.
- For a raw remote command call `/usr/bin/ssh` with `</dev/null`. An ssh call without
  `</dev/null` may never return.

## timeout

- `timeout` is a bashy builtin. Wrapping a command that stays attached to a child (for
  example `bashy sprint assign` or `bashy weave start`) kills the child at the deadline.
- On Windows `timeout` cannot start an extensionless launcher (todo e4d40017).

## `command -v` and `type` do not see in-process applets

- `command -v` and `type` cannot see bashy's in-process applets. A skill-script
  requires-probe such as `has=jq` fails on native Windows although the applet exists.
- Do not declare `has=` for a tool that bashy ships in-process (todo f9e0a8bd).

## Registering a host binary under a shipped name

- `bashy commands add` under a shipped verb name is refused. bashy ships `ollama` and
  `curl` verbs.
- Register the host binary under another name, for example `ollama-host` or `curl-host`.
- On Windows a bare `curl` or `python3` on PATH does not run under bashy.

## Strict POSIX mode gates builtins on PATH

- In the bashy-only build image `/bin/sh` is bashy in strict POSIX mode. Every regular
  builtin (`test`, `[`, `echo`, `printf`, `true`) is PATH-gated.
- `type test` says "shell builtin", but it runs only when PATH has an entry of that name.
  The image keeps them in `/opt/bashy/bin`.
- Replacing PATH with `/bin:/usr/bin` gives `test: command not found`. Keep the inherited
  PATH in the caller.

## Running a foreign script that needs host tools

- Run control scripts as `/bin/bash script` with a shim-free PATH.
- For a foreign driver script, run it under `env -i` with a host PATH and pass through only
  the variables it needs (for example `SSH_AUTH_SOCK`).
- Symptom "bashy chat: unknown command <script>" on every `#!/usr/bin/env bash` hook means
  the bashy home's `shims/{bash,sh,zsh}` were rewritten to exec another binary
  (todo 3d47facb). Each shim must `exec '<installed bashy>' "$@"`. Until repaired, commit
  with a PATH that has a bash 4 or later ahead of the shims.
- macOS system bash 3.2 lacks `declare -A` and `mapfile`. Run scripts that use them under
  bashy.

## Known shell defects (filed, open when recorded)

Check the todo before relying on the behaviour.

- `jobs -rp` is empty inside `$(...)` and pipelines (todo 180a0bd3).
- `exec PROGRAM` does not replace the shell, so the program survives TERM (todo 941f35b6).
- coreutils `rm -f` races a vanishing file (todo 8302f07a).

## Rules that are by design

- A safety check blocks `rm` inside `sh -c` and `find -exec` scripts. Deletes hidden in
  child commands are gated on purpose. Do not route around it. Delete with a direct,
  visible command.
- Flag precedence is system < shell env/config < command env/config < explicit flag. An
  explicit flag always wins, for example `--no-yolo` over containment defaults.
- The bashy shell rewrites literal home paths in command text to `$HOME`. A literal path in
  a heredoc or argument changes under you. Write `$HOME/...` or `~` and let it expand at
  run time.
