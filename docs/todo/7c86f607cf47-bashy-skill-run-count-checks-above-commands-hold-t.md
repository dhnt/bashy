---
id: 7c86f607cf47
kind: bug
title: 'bashy skill run: count checks above commands, hold the write limit'
seq: 1798146167
status: done
priority: p1
created: 2026-12-27T16:19:20.048492Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T13:08:22.839027Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T19:00:38.71259Z
---

bashy skill run NAME reports "uncontracted: ran, not verified" for a skill whose @ensure stands above a command or at the end of the script, though the check was made and passed; only checks on functions count. The reader then checks everything again. Read the contract from every decorated command too (yoke pkg/unit ReadContract). And a skill whose script says "# Writes only: ..." is not held to that line. Done when such a skill is reported valid after its checks passed, and a skill that writes something else than it names is refused with exit 126, both with tests.
