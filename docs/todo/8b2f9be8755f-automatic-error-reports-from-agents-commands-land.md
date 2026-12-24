---
id: 8b2f9be8755f
kind: bug
title: Automatic error reports from agents' commands land in the owner's Needs-you list
seq: 5153
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T03:50:11.619921Z
---

Seen 2026-12-23: all 11 open Needs-you items were automatic error reports, ten of kind triage and one session server incident. None asked a question. Examples: a mistyped verb, a timeout, a sprint not found.
Cause: a triage report goes steward, assistant, owner. Both seats were vacant ("skipped-vacant"), so it landed on the owner at once. The titles are mostly <redacted>, so a person cannot tell what is asked.
Wanted: a report with nothing to decide stays in the feedback/todo list when no agent holds a seat, and never becomes a card or popup for the person. A real question still reaches the owner. Rule: agents do the work, people answer only go/no-go, credential, policy and budget questions.

Seen 2026-12-24, same work:
- The report keeps the first line on stderr, which may be bashy's one-time hint ("claude detected, and this repo has no agent config") and not the error. `bashy tar cf - --transform s/a/b/ a` gave a report whose text was the hint. Keep the error line, leave hints out.
- An ordinary "no such file" from a command also raises a report. Only faults of bashy itself should: an ordinary failure with a clear message is not one.
- One refused flag gave two reports 15 seconds apart. Same tool and same flag = one report.

Seen again 2026-12-24 (Sprint 973): the usage text of a script called with --help was reported as an error; "sprint not found" and a refused "sprint claim" were reported as "unknown command"; a test sample text was reported from a test run; and with every word redacted the reader cannot tell what failed, so each report cost a message to the sender.
