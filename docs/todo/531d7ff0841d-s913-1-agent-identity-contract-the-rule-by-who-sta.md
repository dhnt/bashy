---
id: 531d7ff0841d
kind: story
title: 'S913.1 Agent identity contract: the rule by who started it, and an assertion for every kind of caller'
seq: 4687
status: done
priority: p0
labels:
    - shapeware
reporter: claude-fable5.2
created: 2026-12-16T16:59:57.370939Z
assignee: pool-l7ibuf4k4upz4ao6
sprint: 913
sprint_id: 97f94cb6-ff56-5890-a973-839e819d2aa4
sprint_title: The agent identity contract says who every caller is, with an assertion per case
closed: 2026-12-16T17:53:38.050074Z
closed_by: pool-l7ibuf4k4upz4ao6
prepared_by: claude-fable5.2
prepared: 2026-12-16T16:59:57.848074Z
prepared_digest: sha256:608fd9bd992e39a477ab9d4ea6226482a63b5435103df3308ff045c76655311f
submitted_by: pool-l7ibuf4k4upz4ao6
submitted: 2026-12-16T17:50:37.424059Z
---

Owner, 2026-12-16: 'shapeware specs: we are missing the specs/assertions for the case.' The case: build 80015c8 (Sprint 912, S912.2) changed who a caller is and refused the outpost's own services, the gateway polling loop and the owner's own attended session for about three hours on the dev box.

Inspected: the surface has a contract, bashy/shapeware/agent-identity/CONTRACT.md (assertions A-01 to A-24, judge.sh, dag.md, mutation evidence). Sprint 912 changed the behaviour and did not touch it (no commit under bashy/shapeware between 9b460e86 and origin main), and its judge was not part of the story's gate. A-01, 'a caller that is not an agent is not named and not refused', would have failed on that build. The contract still describes the earlier behaviour (an agent session is given an ad hoc name), which the owner's rule replaced.

Do, spec first:
1. Rewrite the rule in the contract: started by the person is the person, with the tool as the channel; started by the dispatcher is a roster member; started by the outpost's service manager is the outpost; anything else is unattributed. Decided from the process tree; environment variables are display hints; a remote assistant is the person by the signed-in account.
2. One assertion per case, each with its exact command and expected output: a person's attended vendor session; a background job started by that session; a dispatcher-launched worker with every launcher variable removed; a person's session with BASHY_AGENT set to a member's name (it stays the person, and an authored message says so); a supervised service; the gateway polling loop under the service manager; a detached caller refused, with a fix that works; a request for help never refused; the off switch. Keep the assertions that still hold; retire the ad hoc naming ones with the reason.
3. Name on the card which assertions build 80015c8 fails, by running the judge against it if the binary is at hand (the dev box keeps it as a backup), else by reading.
4. The code already conforms after ccae30c8 and 2051035a; fix what the new assertions expose.
5. Run the surface's judge on the gate host against origin main and record the result; add the surface's judge to the checks of any story that touches yoke/pkg/bus, pkg/principal or the front door.

Rule this serves: umbrella CLAUDE.md, 'Spec first on a shapeware surface'.
