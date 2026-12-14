---
id: a03a2bc8f744
kind: bug
title: 'S864 follow-up: retired-seat mail for reused manager names; successor dropped from the board'
seq: 4385
status: done
priority: p1
labels:
    - sprint
    - mb
created: 2026-12-14T14:00:37.762413Z
closed: 2026-12-14T14:05:41.34811Z
---

Follow-up to Sprint 864 S2 (yoke 34f8ed06), found in a post-merge read. Fix forward.

1. Mail to a reused manager name is still dropped silently.
   `sprintForward` in yoke/pkg/bus/sprint_forward.go stops at the second ended
   sprint with the same Owner and delivers to the old name with no notice (test
   case "shared"). On this host 43 manager names own more than one ended sprint
   and no live one (e.g. claude-opus5.5, codex-gpt5.6-sol).
   Fix: when every ended sprint of that name records the same successor,
   forward to it. Otherwise exit non-zero, naming `bashy mb send conductor:N`
   for the sprints in question, or `bashy ask`. A name with a live sprint or a
   live instance is unchanged.

2. The successor is not kept on the board.
   `sprint end 864` printed "successor: steward", but the stored card has no
   `successor` field. The board file was rewritten 2 minutes later. Probable
   cause: an older bashy (the `meet serve` process started 12-13) loads and
   saves the board with a struct that lacks the field. Confirm the writer and
   record the root cause. The fix lives in the venue: update the installed
   bashy to a build that carries the field, so every writer keeps it.

## Findings and resolution

- Product defect. The second ended seat short-circuited the lookup before
  successor checks. Collect all matches, preserve live owners, holders and
  instances, and follow only a unanimous nonempty successor. Otherwise list
  the matching conductor commands and `bashy ask` before any post is written.
  The shared, missing and conflicting cases in TestMBSendSprintSeat all
  delivered to the retired name before the fix and passed after it.
- Environment. The queue lock identified PID 22238 for the 05:51:56 save.
  The command trace and the matching card entry identify
  `sprint goal add 862 --id S2`. The Meet server did not make that save.
  The first successful intervening edit was `sprint edit 862` at 05:51:40.
  The exact first loss cannot be dated from the last lock alone.
- The installed CLI dispatched to a cached sprint adapter linked to Yoke
  c74e50dc. Its typed board omitted successor, so saving even an unrelated
  sprint dropped the field across the board. Replaying an edit of 862 on
  an isolated two-card board with that adapter removed 864's steward field.
  The same edit with the S864 adapter preserved it. Refresh the host and
  adapter pins together. No board schema change is needed.

Installed Bashy 9793e7f5 with Yoke d9657bbc and refreshed the cached
sprint, weave and mb executables. The installed sprint edit preserved
864's successor on the isolated board. The mb adapter forwarded agreement
to steward and refused disagreement with both conductor commands and exit 1.
Restored only 864's missing field from its end entry under the queue lock.
Targeted bus, weave and source pin tests passed.
