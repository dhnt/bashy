---
id: 8cda4d553000
kind: bug
title: Hand-added sprint board app offers an unusable host-owner link
seq: 5026
status: todo
priority: p2
created: 2026-12-22T10:25:40.935593Z
---

Backlog from Sprints 955 and 956 on 2026-12-23. A console bug, separate from this workflow.

## Original scope (background only)

A hand-added board app entry that requires an authenticated user and has no trusted identity offers a host-owner link that appears unusable. This is a code-reading hypothesis. Confirm the root cause in a sandbox before changing anything.

Compare the hand-added entry with automatic console registration. Check whether owner verification is keyed only to the automatic entry, whether the link resolves under the app entry’s base path and whether a loopback-bound console issues any session. Verify the outcome from the second owned outpost’s browser without human intervention. The entry should offer a working owner route or explain why it is unavailable.

Coordinate with Sprint 952 Needs-you #5018 (9d277f8f27fb) and board return #5017 (da095f204505) on review/needs-you. Reuse the return-path work and isolate the separate entry-registration issue.

## Related work and evidence

Sprint 952 #5017 (da095f204505) and #5018 (9d277f8f27fb) were originally submitted on review/needs-you. The board return fix addresses the missing return target and sessionless loopback. It does not grant trust to another app entry.

- qiangli/yoke e28bf2ea8be2f884fd574bdff3aa2614c4e6b18a includes the implementation and regression tests. The ask and team packages and 51 selected webconsole tests passed, including TestDOMNeedsLogin, TestDOMNeedsGroups, TestNeedsTwoOutposts and TestBoardAnswerRefusesPairedDevice. Cross-platform vet passed before final presentation edits. The original webconsole baseline had 18 failures. The full suite was not rerun.
- qiangli/bashy 6dafd3ed4605c2be9bb4f22071b002691ba9736b contains the HITL contract. Spec check and source passed. The original gate build and judge were pending at handoff.
- dhnt/bashy 2505bcbd046ada2d831cd9488294eb8c6dbbf7e2 holds the Sprint 952 records only.

The two-group browser view uses a fixture. Separate HTTP consoles demonstrated session isolation. Each live console still supplies its own queue. Sprint 955 #5030 (ed471d2b7627) covers drawing another owned outpost’s records locally.

Sprint 973 story dfdac63264a2 restores those records and ports the work onto the Sprint 968 cards. The entry-registration question here remains separate.
