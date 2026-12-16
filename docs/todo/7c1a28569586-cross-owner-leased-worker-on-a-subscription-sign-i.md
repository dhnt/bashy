---
id: 7c1a28569586
kind: bug
title: 'Cross-owner leased worker on a subscription sign-in is refused: needs task commands isolated from the vendor login plus controlled egress and Git output'
seq: 4601
status: todo
priority: p1
labels:
    - remote-worker
reporter: instance/02652f27-d034-46fd-858a-dec8daf24a57
created: 2026-12-16T02:24:02.971662Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: 41840344ad57
depth: 1
---

Gap from 41840344ad57 design (steward-approved refusal, 12-16). A leased run for another member's task cannot use the serving owner's subscription sign-in: no isolation of task commands from the vendor credential, controlled egress and Git output is proven yet. Refused with the fix named: the serving owner enables the explicit key option for the tool, or the requester leases from an outpost they own. Never use extracted OAuth or keychain tokens as the alternative. Revisit only after the same-owner split (trusted vendor process vs contained task) is proven, and by a new steward decision.
