---
id: 8c901beb09a7
kind: feature
title: 'A Bash# script waits its turn as a whole: # One at a time: NAME'
seq: 1798146172
status: done
priority: p1
labels:
    - dhnt-lang
created: 2026-12-27T17:39:16.791209Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:30:50.192235Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T19:00:34.689701Z
---

@claim holds for the one command, block or function below it. An author who puts it at the top of a script means the whole script, and gets one command under the claim and the rest outside it.

A Bash# script says it once, in its opening comment, beside "# Writes only:":

    # One at a time: path:$PWD

Done when:
1. The whole script, its checks and the scripts it starts run under that claim; the next one waits. Without a turn within 5 minutes (or ", wait 10m") nothing runs, exit 9.
2. A script that contradicts its own limit or cannot be read is refused before it waits.
3. The claim is given back however the script ends, and a claim of the same name inside it does not wait for itself.
4. Only a script that is run as Bash# reads the line; in plain bash it is a comment.
5. A line that cannot be read is an error and nothing runs.
6. --bashsharp --help and docs/decorators.md say so.
