---
id: b409deb98456
kind: story
title: A. List and call a registered command on another owned outpost without copying credentials
seq: 5029
status: todo
priority: p1
created: 2026-12-22T10:34:46.138242Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

MVP. In a sandbox an agent on outpost A discovers an offered command registered on the same owner’s outpost B. Use the existing offer and remote call route to run todo add, sprint show --json and sprint board --json. Verify the write on B and compare returned records with B’s local records.

Use the Unix owner class at the existing gate, with metering. No per-offer audience or manually exported account bearer should be necessary for that owner. Check that another owner does not inherit this access. Reuse command portability #4657 and keep the missing-credential diagnostic in #5028. Update covered contracts first and run the agent-identity judge on the gate host.
