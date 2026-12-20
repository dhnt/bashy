---
id: b1805c7c368d
kind: feature
title: 'S936.4 one shipped kb page: working in repositories other agents are using'
seq: 4894
status: done
priority: p2
created: 2026-12-19T15:24:31.303383Z
assignee: pool-cpyrvqfmzydyuqnu
sprint: 936
sprint_id: 767f98b7-666e-59a1-823a-761a9e7208e0
sprint_title: 'Concurrent work in the same repositories: a workspace for the manager, an overlap report, claimed pin bumps, one kb page'
points: 1
closed: 2026-12-20T04:32:08.958927Z
closed_by: pool-cpyrvqfmzydyuqnu
submitted_by: pool-cpyrvqfmzydyuqnu
submitted: 2026-12-20T04:32:07.121912Z
---

The rules for several agents or sprints working in the same repositories are spread over the project instructions and individual agents' notes. No kb page states them; a search of the shipped kb for workspace, isolation and concurrent work found none.

Wanted: one page in the kb that ships with bashy, written for an agent of any vendor that is about to start work in a repository others are working in. It states, each with the command: look first (the overlap report, `bashy claim list`, `bashy weave list`, `bashy inbox`); work in a workspace or clone, never in the shared checkout; commit with a pathspec and never stage everything; never stash in a shared checkout; rebase onto origin before each push and rerun the unit tests; push the producer before the consumer's pin; take a claim for a pin bump and a gate lane; say what you are changing and announce the merge; when a rebase conflicts in a file another live sprint changed, stop and ask. It also says why bashy uses clones and not git worktrees, in two sentences.

Written last, so it names the verbs the other stories of this sprint deliver. No new rule is invented in the page: each is already an owner rule or a recorded lesson.

Acceptance: `bashy kb search "work in a repo other agents are using"` returns the page first; the page follows the kb guidelines and names no host, login or path.

## Ship one searchable page on concurrent work.

1. The exact acceptance query ranks it first.
2. Show the overlap, claim, run and inbox checks.
3. Explain clones in two sentences and show pathspec commits. Forbid shared stashes and staging everything.
4. Rebase and retest before push. Stop on a shared conflict.
5. Cover producer order, pin and lane claims, intent and merge notices.
6. Use only shipped verbs and omit private details.
