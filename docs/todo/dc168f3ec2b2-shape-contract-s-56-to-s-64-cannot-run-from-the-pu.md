---
id: dc168f3ec2b2
kind: task
title: 'shape contract: S-56 to S-64 cannot run from the published yoke module'
seq: 1798146332
status: todo
created: 2026-12-30T14:25:37.303734Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Test defect, not product. The TestAppServer tests read testdata/shaped/serverapp/app, which has its own go.mod, so Go leaves the folder out of the published module. The nine assertions fail when the judge runs against published pins (same on rc.65-dev) and pass from the yoke source tree (9 of 9 on a08d309b). Fix: keep the fixture's go.mod under another name and write it in the test, as the other fixtures do; then run the judge against published pins.
