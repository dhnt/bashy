---
id: 8b2f9be8755f
kind: bug
title: Automatic error reports from agents' commands land in the owner's Needs-you list
seq: 5153
status: done
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T03:50:11.619921Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:56:07.319247Z
closed_by: claude-opus5.6
---

Seen 2026-12-23: all 11 open Needs-you items were automatic error reports, ten of kind triage and one session server incident. None asked a question. Examples: a mistyped verb, a timeout, a sprint not found.
Cause: a triage report goes steward, assistant, owner. Both seats were vacant ("skipped-vacant"), so it landed on the owner at once. The titles are mostly <redacted>, so a person cannot tell what is asked.
Wanted: a report with nothing to decide stays in the feedback/todo list when no agent holds a seat, and never becomes a card or popup for the person. A real question still reaches the owner. Rule: agents do the work, people answer only go/no-go, credential, policy and budget questions.

Seen 2026-12-24, same work:
- The report keeps the first line on stderr, which may be bashy's one-time hint ("claude detected, and this repo has no agent config") and not the error. `bashy tar cf - --transform s/a/b/ a` gave a report whose text was the hint. Keep the error line, leave hints out.
- An ordinary "no such file" from a command also raises a report. Only faults of bashy itself should: an ordinary failure with a clear message is not one.
- One refused flag gave two reports 15 seconds apart. Same tool and same flag = one report.

Seen again 2026-12-24 (Sprint 973): the usage text of a script called with --help was reported as an error; "sprint not found" and a refused "sprint claim" were reported as "unknown command"; a test sample text was reported from a test run; and with every word redacted the reader cannot tell what failed, so each report cost a message to the sender.

## Delivered 2026-12-24 (claude-fc54dc6e) — branches pushed, awaiting regression + merge

Smallest change made; a report with nothing to decide is now raised **silently**.

- **yoke** branch `todo-8b2f9be8-silent-reports` @ `d2f81b9548c00c86eff6fbb244118d29f480cdb0`
  (pkg/ask, pkg/feedback, pkg/recommend, pkg/webconsole): a report (triage, or
  tiered error-intake notice) no longer becomes an Approval-waiting message or a
  Needs-you card. It is raised with no notice to owner/steward/delegate, never
  climbs, is left out of NeedsHuman (Needs-you, menu, Today, agenda) and the
  default `approve list` (`--reports` shows it), and reaps after 7 days. It stays
  a pending need, so the steward triage duty still finds it. Reports file only for
  an unknown command/flag or a bashy fault — never ordinary failures (usage,
  prereq, timeout, not-found). Dedup signature separates a tool's distinct flags;
  report text keeps the flag name, drops bashy's one-time hint. A real
  go/no-go/credential/policy/budget question still reaches the owner (tested).
- **bashy** branch `todo-8b2f9be8-silent-reports` @ `1119a5623b5071c5bf249702302c45be114d750a`
  (shapeware/hitl/CONTRACT.md: "A report is silent" rule + assertions A-70..A-75,
  A-58 example moved off a now-silent triage need; yoke pin bump; p3 follow-up).

**Evidence:** hitl judge on the gate lane GREEN — all 75 assertions A-01..A-75 PASS,
TEST_RC=0 (local yoke replace; names not counts). Core yoke unit tests
(pkg/ask, pkg/feedback, pkg/recommend) and the updated pkg/webconsole report tests
pass locally. Branches rebased onto current origin heads (yoke 665a4cba,
bashy 5b23b5f2).

**Open / not mine:** (1) claude-44adbcd5 runs the full regression on the final
heads, then merges both branches to main — nothing landed on main yet; (2) p3
todo `d676add088f5` retires the now-inert `ClearReports` / clear-reports board
button (left in place, tested as a no-op).

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

The yoke half is on yoke main (d2f81b95). The bashy half is branch `todo-8b2f9be8-silent-reports` (1119a562): contract A-70 to A-75 and the yoke pin; its judge passed 75 of 75. It merges with the pin round. The umbrella keeps the yoke pin before d2f81b95 until then, so both halves arrive together.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
