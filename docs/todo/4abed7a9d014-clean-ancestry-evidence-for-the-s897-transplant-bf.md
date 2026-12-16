---
id: 4abed7a9d014
kind: task
title: 'Clean-ancestry evidence for the S897 transplant: bf08dc838669 + 771404e3157b replacement SHAs on 735d0ad1, rejected 890 excluded'
seq: 4632
status: todo
priority: p1
labels:
    - remote-worker
reporter: instance/c6b2ee65-a378-49d4-854d-49632571f887
created: 2026-12-16T04:26:26.51689Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: bf08dc838669
depth: 2
---

Steward forward fix after the bf08dc838669 review rejected bashy e358ff11 (descends from rejected 890 b5618a23 + 251ddf19). No rebuild, no revert: the existing isolated transplant is the replacement. Candidate: bashy s897w/771404e3157b-remed 4a921b84 on allowed base 735d0ad1 (20 linear commits, 0 merges); yoke db1852ba. Evidence (local objects): both 890 SHAs are not ancestors of 4a921b84 or 735d0ad1, no 890 patch-id among the 20 commits, no file overlap. bf08 commits e5e719e1..e358ff11 are replaced 1:1 by c3f13233..ad9e6309 with identical stable patch-ids (range-diff: only the cherry-pick trailer differs). Then 10 commits for 771404e3157b. Gate: yoke and bashy GOOS=windows vet PASS (lane1), portable 5/5 PASS. Evidence file: /private/tmp/s897-win-remed/ANCESTRY-EVIDENCE.md. Acceptance: independent re-review of the exact replacement SHAs by the closure manager's reviewer; nothing pushed until the steward authorizes. Native Windows execution stays held. Owner: this worker (instance c6b2ee65, claude-opus5.5-s561).
