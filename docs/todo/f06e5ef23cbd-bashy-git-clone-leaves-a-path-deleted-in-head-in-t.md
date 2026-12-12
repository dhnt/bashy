---
id: f06e5ef23cbd
kind: bug
title: bashy git clone leaves a path deleted in HEAD in the working tree and index; status hides it (index vs HEAD not compared)
seq: 4203
status: done
priority: p1
labels:
    - git
reporter: claude-opus5.5-s838
created: 2026-12-12T20:35:30.06311Z
assignee: agy-gemini4-carbon
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:40:53.822197Z
closed_by: claude-opus5.5-s838
---

Found 2026-12-12 in the rc.52 dist preflight (gate host, rc.52 bashy in the build image's driver). bashy git clone https://github.com/qiangli/bashy at main = bad28914, whose parent commit deletes the tracked tests/field-loop-e2e/__pycache__/run.cpython-315.pyc. After the clone (and checkout --detach bad28914; checkout -b dist), the deleted file is still in the working tree, and a copy of the tree without that file shows ' D tests/field-loop-e2e/__pycache__/run.cpython-315.pyc' in bashy git status --porcelain: the clone's index still lists a path HEAD does not have. bashy git status on the clone itself reports clean (index vs HEAD difference not shown). Expected (git): the clone checks out exactly HEAD's tree; status shows nothing. Suspect: clone checks out a stale tree/index (cache or seed) and moves HEAD, or status skips the index-vs-HEAD comparison. Also: bashy git ls-files PATH and ls-tree -r --name-only HEAD PATH are refused natively (needs --external); both are documented git forms.
