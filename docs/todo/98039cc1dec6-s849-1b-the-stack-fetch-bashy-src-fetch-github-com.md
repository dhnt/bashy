---
id: 98039cc1dec6
kind: task
title: 'S849.1b the stack fetch: ''bashy src fetch github.com/dhnt/bashy'' refuses (''commit fd09361f49e1 not found in https://github.com/dhnt/bashy''). Root cause (product defect, found in the G3 rehearsal on the gate host 12-13): yoke pkg/src aliasForPath maps github.com/dhnt/bashy to the ''bashy'' alias and bashy srcPinnedCommit gives it src.ReleaseCommit(), the qiangli/bashy CLI commit, which does not exist in the dhnt/bashy superproject. Fix: dhnt/bashy is its own repo: fetch the newest superproject commit on its default branch whose ''bashy'' gitlink equals the release commit (fail loudly naming the fix when none pins it), hydrate the submodules bashy, bash, outpost and yoke, and report pristine against that commit; src status/upgrade treat it the same. qiangli/bashy and its ''bashy'' alias unchanged.'
seq: 4296
status: done
priority: p1
created: 2026-12-13T13:41:40.597462Z
assignee: claude-fable5.2
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T15:08:09.356921Z
closed_by: claude-opus5.5-s849
---
