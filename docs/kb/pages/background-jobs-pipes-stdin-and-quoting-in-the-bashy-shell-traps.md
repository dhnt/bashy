---
id: 01a2933c-63ad-7dde-a0fc-d3357c7bc1d4
seq: 76
form: page
type: gotcha
title: 'Background jobs, pipes, stdin and quoting in the bashy shell: traps for agents'
description: 'Explains why `$!` and `kill $!` mislead after `nohup CMD &`, how to keep a long job alive after a tool call, why a pipe hides a failed test, and which quoting and stdin habits make commands hang or run the wrong text. WHEN a background job "exited" but still runs, a port stays busy, an agent call hangs on stdin, a publish step ran after a failed test, or a remote or dispatched command lost its arguments (keywords: nohup, $!, kill -0, setsid, pipefail, PIPESTATUS, /dev/null, backticks, heredoc, prompts)'
tags:
    - shell
    - background
    - pipes
    - quoting
    - stdin
    - processes
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# Background jobs, pipes, stdin and quoting in the bashy shell

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## `$!` after `nohup CMD &` is a wrapper

- In the bashy shell, `$!` after `nohup CMD &` is a short-lived wrapper. `kill -0 $!`
  reports "exited" while CMD still runs. The real process has parent 1.
- This caused false "silent exit" reports. Find the real process and wait on that PID:
  `ps -axo pid,ppid,command | grep '<unique arg>'`
- `kill $!` does not stop the real process either. Example: a probe server started with
  `nohup bashy app serve --port PORT &` keeps the port. The next start exits
  "address already in use" and every "cold" timing hits the old warm cache.
- Stop it by command line, then confirm the port is free before each run:
  `ps -U $(id -u) -o pid=,command= | grep 'app serve --port PORT' | awk '{print $1}' | xargs kill`
- For `codex exec` use `-o FILE` and treat the file (or `tokens used` in the log) as
  completion. Never judge completion with `tail -c` on the log.

## Keep a long job alive after the tool call

- A plain background job dies with the tool call that started it. Launch runner scripts
  with `setsid nohup ... &`.
- Launch long agents from a tool shell with the tool's own background mode or through
  weave (which uses setsid), never plain `nohup ... &`. The agent is killed when the tool
  shell ends.
- A stop signal may not end a chat-wrapped agent session. The chat wrappers ignored a
  plain stop and needed a forced stop. Run `bashy chat sessions` to count live agents, stop
  the session, then check the process list before reporting "stopped".
- A service unit's PATH may lack the user bin directories. A verb that shells out then
  fails only under the service. Add the user bin directories in the verb.

## A pipe hides a failed test

- Never chain a publishing step after `go test ... | tail`. The pipeline's status is
  `tail`'s, so `&& git push && bashy sprint accept` runs on a failed test.
- Run tests as their own step and read the result, or use `set -o pipefail` or
  `${PIPESTATUS[0]}`.
- Do not pipe `bashy sprint accept`, `git push` or another gated verb through a grep that
  hides its error text. A refusal then looks like success.

## Close stdin on anything that might read it

- `codex exec` needs `--skip-git-repo-check` outside a trusted directory and
  `< /dev/null`. Without the redirect it hangs on "Reading additional input from stdin".
- Dispatch with stdin closed: `bashy sprint assign ... </dev/null`. A worker once hung 80
  minutes at the same prompt because the tool shell left stdin open.
- `gcloud dns ...` hangs without `CLOUDSDK_CORE_DISABLE_PROMPTS=1` and a timeout.
- `aws login --profile <p>` from an agent needs `--region <r> </dev/null`. Both prompt on
  stdin.
- Headless `meet open` needs `--owner <agent>` and `</dev/null`.

## Quoting

- Never put backticks inside a double-quoted shell argument when steering or dispatching.
  The sending shell executes them.
- Nested ssh quoting such as `run 'sudo -iu USER bash -c "..."'` drops positional
  parameters like `$2`. Pipe a script file to `sudo -iu USER bash -s`.
- Never inline `$(...)` or `$?` in a command sent over ssh or into WSL. Stage a script file
  and run it.
- A literal home path in command text is rewritten to `$HOME` by the bashy shell. Write
  `$HOME/...` yourself.

## A patch made in a background command may not persist

- A python heredoc patch inside a backgrounded shell command can print "patched" without
  persisting. Three paid launches re-ran a stale script this way.
- Write scripts with a file-write tool or a foreground command.
- Before a paid launch, compare the local md5 with the stored remote copy and abort on a
  mismatch.
- For a long remote job, pump the remote log to object storage every 60 s so a lost
  session does not lose the evidence.

## Steering a terminal session

- `bashy chat steer` into a codex TUI can type the text without submitting it, even with
  `--enter`. An unsubmitted steer silently idles a worker and looks like a stall.
- Within about 1 minute check that the session started a turn: process CPU time moves, or
  files change. If not, it is a venue issue, not a worker fault.
- In a steerable session (board or chat `steer` delivers text plus Enter into the PTY),
  never take a person's decision through a multiple-choice dialog. An injected steer line
  lands on the open dialog and selects the first option, which produces a false
  "approved". Ask in plain text and wait for a typed reply in the person's own words.
  Re-ask when a bare option label arrives right after a steer.

## Checklist before reporting a job state

1. Find the real PID by a unique argument, not by `$!`.
2. Confirm the port or lock is free after a stop.
3. Read the test result as its own step before any push or accept.
4. Check that every non-interactive command had `</dev/null`.
