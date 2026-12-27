---
id: 4cc77b6b74eb
kind: doc
title: 'BULLETIN.md in the public bashy repo: serious bugs, security and other important notices'
seq: 1798146105
status: todo
priority: p1
labels:
    - docs
created: 2026-12-26T21:11:30.623993Z
---

Owner, 2026-12-26: yes to one page in the repository instead of Sprint 979, renamed: 'something like bulletin not just for bugs/defects but also for others like security and any important issues'. Start right after the release that is being prepared now.

What: BULLETIN.md at the root of qiangli/bashy, newest first. Each entry: date, kind (security, bug, outage, change, notice), affected versions, what happens, what to do now, fixed in. Plain words, short.

Agents read it: the bashy guide (AGENTS.md and the shipped kb page) says to check it on the public repo when something serious fails and before an upgrade. No new command, no signing, no hosted part, no automatic stop.

Release step: the runbook gets one line, update the bulletin with every release.

Security rule: a security entry is added only when the fixed release is public.

First entry: installing Python in a bare container fails in rc.61, because Alpine withdrew the pinned musl package; name the release that fixes it.

Done when: the page is on main, the guide and the runbook point to it, and the public-text check passes.
