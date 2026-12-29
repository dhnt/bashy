---
id: c79c02f4a091
kind: feature
title: Bash# checks what a script says it does against what it does, and stops with an error
seq: 1798146150
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T11:25:51.705378Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:25.92509Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T17:23:02.482985Z
---

Owner, 2026-12-27: bashy should help the case in https://dev.to/qiangli/santa-checks-his-list-twice-does-your-ai-agent-1e07 ; built into Bash#, it detects the contradiction and gives an error. Case: a message says "Writes only: nothing. Run: bash msg/report.sh"; the script also changes the records.

Today (installed v1.0.0-rc.64-dev, 2026-12-27):
- `bash msg/report.sh`: records changed, exit 0, no notice.
- the reader sources it inside a function with @guard(effects: "read"): the write is refused, records safe. But the reader must know to do this, and the exit status is 0 (story 00e377f44733).
- `bash FILE`, /bin/bash FILE or python3 inside that guard: refused whole with "effects are unknown", exit 126. Safe, but an honest script cannot run either.
- `bashy --bashsharp --check FILE` on a function marked @effects("read") that writes: exit 0, says nothing.
- a write limit cannot name files: "Writes only: out.txt" cannot be stated.

Done when:
1. A script can state its claim in a place an ordinary author would use (front matter or a header line such as "Writes only: nothing"), and one short command lets the READER state it for a script that has none. Names chosen by the usual cold poll.
2. Before anything runs, the claim is compared with the script. A clear contradiction is an error naming the file, the line and both sides ("says: writes nothing; line 3 writes records/*/state"), with its own non-zero status. --check gives the same error.
3. What cannot be decided by reading (a computed path or command, another program) is reported as "cannot tell", never as safe, and the claim is enforced as a limit while it runs. A refusal ends in failure.
4. A claim may name files or folders; links and .. do not get around it.
5. The limit follows into a plain shell script started by the script. Another program (python and so on) runs only under an operating-system limit or is refused with that reason.
6. A script with no claim behaves as plain bash today. It may be reported to an agent, not blocked.

Tests, scripted, no model: the post case and its expense twin are stopped with the records unchanged; an honest twin runs normally; writes through a pipe, tee, cp, mv, a subshell, eval, a variable command and a child script; false alarms counted on a set of honest scripts.
Limits to state in the docs: it helps only when the script is run through bashy; it finds a broken claim, not every bad script.

## What exists, checked 2026-12-27

No check before a run finds the contradiction: `bashy --check`, `bashy --bashsharp --check` and `bashy skill add` all accept a script that is limited to read and writes. `skill run` compares only declared bindings with the declared cap and says itself that it is not a confinement. The runtime limit does refuse the write. A static analysis to look at first: AnalyzeScript in yoke pkg/lens (used by skill_script_local.go), today for literal pure-output scripts only.

Accepted only after an agent of another vendor than the builder reruns the cases on the built binary, and the supervisor repeats a sample.

## First step: the message is written in Bash# (owner, 2026-12-27)

`@guard(effects: "read")` plus `@ensure("unchanged")` around the call already covers the case at run time on the installed build: the after-check alone ends with "postcondition failed", exit 3, after the damage; the limit prevents the damage. Ship this as the documented message form with an example and tests first. The author still has to write the check by hand (a checksum before and after); a shorter form, for example a header "Writes only: nothing" that sets both, and the check before the run, follow.
