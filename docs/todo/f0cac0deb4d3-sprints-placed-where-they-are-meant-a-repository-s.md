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

## Progress, 2026-12-20

Built and pushed (yoke `1b95aabb`, `baab2f0`; pins in outpost, ycode, bashy and here):

- A repository sprint writes `docs/sprint/<uuid>.md` (uuid, title, the filer's number, column, plan reference) when its column changes.
- `bashy sprint` creates a card, in the record's column, for each open record this host has no card for.
- With no checkout around the working directory it looks under `$BASHY_HOME/src`, reading folder names and the record files only.
- A done record drops the sprint from the "not on this host" list. Sprints that ended before records existed are not backfilled.
- The record file decides whether a write is needed, so an older bashy on the same host that drops the card field causes no rewrite.
- Records for the 22 sprints open at handoff are committed in their repositories.

Proof: five tests in `pkg/weave/sprint_repo_record_test.go`; the whole package passes on the gate host (1313 pass, 0 fail). A fresh clone with an empty bashy home showed the 14 open sprints filed here in backlog, from inside the clone and from outside it with the clone under the bashy home.

Found on the way: bashy runs `sprint` through a per-command helper built from the pinned source tree in the bashy home, so the change reaches a host only with a build whose source pin record includes it.

Left open:

1. A card that exists on two hosts is not reconciled when the record changes on one of them.
2. A sprint that ends keeps its record (marked done), so the folder grows; deleting on end would keep it to open sprints.
3. Inside a clone, the "not on this host" list is still built from every story and still lists the sprints that ended before records existed.
4. A card created from a record does not carry the sprint's epic, acceptance or goals.
5. A host sprint's stories still land in the current repository unless `--user` is passed; the board does not mark which kind a sprint is.
6. Running `bashy sprint` at the umbrella root misses records in submodules. Sprint 651 appeared only after running it inside Yoke.
   Item 6 is done in Yoke 69dd4418 (f52132576f4c). The board now reads sprint records from direct submodules.

## Seen on the new dev machine, 2026-12-21

- Item 4 in practice: the card for Sprint 947, created here from its record, had no primary goal and no spec, so `sprint take 947` refused ("requires a primary goal and master execution plan"). I restored both from the plan doc with `sprint edit`.
- `sprint edit N --spec` sets the card but does not rewrite `docs/sprint/<uuid>.md`. The record picks up `spec_ref` only on the next column change (Sprint 948's record gained it at `sprint end`). Until then another host gets the sprint without its plan.
