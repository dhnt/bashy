---
id: 126a976de4d4
kind: task
title: 'Windows: git checkout stops when HEAD cannot be replaced for a moment, and then says the index is unchanged'
seq: 1798146294
status: todo
priority: p1
created: 2026-12-30T00:40:03.976278Z
---

Seen once on Windows (2026-12-29, yoke 182d79bc, TestCheckoutKeepsLocalWork/unstaged_deletion_in_the_way/checkout_-B_x_old; 5 of 5 passes afterwards). os.Rename of HEAD.lock to HEAD: Access is denied. Two faults: (1) no short retry of the rename, as Git for Windows does; same family as todo 7e88ee629be3. (2) checkout_move.go: SetIndex runs before setRefs; when setRefs fails, the message says 'HEAD, the branches and the index were not changed' although the index holds the target. Its advice 'git checkout -- FILE' then restores the target's content, not the old one. git checkout HEAD -- FILE does restore it. No local work was lost in the case seen. rc.63 has the same order and message (read in the code), so no regression. Wanted: retry for a short time; on failure put the old index back or say truly what changed, with advice that works; a test that makes setRefs fail.
