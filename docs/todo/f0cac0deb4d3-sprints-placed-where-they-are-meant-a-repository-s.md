---
id: f0cac0deb4d3
kind: feature
title: 'Sprints placed where they are meant: a repository sprint''s state travels with the repository; host sprints stay on the host; the board finds repositories under the bashy home'
seq: 4941
status: todo
priority: p1
labels:
    - sprint
reporter: claude-fable5.2
created: 2026-12-21T03:32:23.612142Z
---

Owner direction, 2026-12-20, after a new dev machine showed no sprint on its board.

Rule (owner): a sprint or todo is placed where it is intended. One for a repository lives in that repository and travels with it; that is how a team shares sprints and todos. One for the host stays on the host. If a repository is shared, its sprints and todos are shared with it; access to the repository is the trust decision. A sprint number is a label scoped to its parent, like any entity: addressed by uuid, slug, or parent plus number, so the same number in two repositories is allowed.

Found at source (yoke pkg/todo, pkg/weave/sprint_from_repo.go):
- Todos and stories already follow the rule: committed docs/todo/ in a repository (the default inside one), the personal host list with --user.
- A sprint card does not. Only uuid, title and the filer's number travel, in story frontmatter. Column (backlog, doing, ended), plan reference and acceptance stay on the filing host; a card made on another host always starts in backlog.
- The board lists sprints with no card only for the checkout the command runs in. With no repository given and none around the current folder, a fresh host shows nothing.
- A host-only sprint has no home of its own: its stories land in the current repository unless --user is passed. The board does not mark which kind a sprint is.

Proposed, kept small:
1. One committed record per repository sprint next to its stories: uuid, title, state, plan reference. State then travels; stories stop repeating the title.
2. Lease, session thread, goals and the local number stay on the host.
3. Mark each card repository or host; a host sprint files its stories in the personal list by default.
4. With no repository on the command line, in the agent's instructions or around the current folder: look under $BASHY_HOME/src for repositories with a story store, and list their sprints on the board grouped by repository, each with its parent. An explicit repository always wins. Cache per repository head.
5. Still no card until the first verb names the sprint.

Not decided: the record's file name and format; how two hosts changing one sprint's state merge. Needs the prior-art note and a plan before dispatch. Related kb page: a-sprint-does-not-show-on-a-new-host-bashy-sprint-show-creates-t.
