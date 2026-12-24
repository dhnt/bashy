---
id: dfdac63264a2
kind: task
title: All work in, all repositories clean before the freeze
seq: 5176
status: assigned
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:31:29.179528Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

Owner, 2026-12-23: every module clean and merged, no unmerged branches (sh, bash, bashsharp, bashy, coreutils, yoke, outpost and the hosted repository above all), weave and sprint workspaces cleared, no open Needs-you and no Needs-steward item.

Done 2026-12-23: 38 remote branches whose work is in main were deleted after a verified backup. No open pull requests, no stashes, no weave workspaces.

Left:
- Branches of the running sprints 965, 971, 972 and GitHub bashy issue 8: their managers delete them at close.
- `review/needs-you` in yoke and bashy, stories 9d277f8f27fb and da095f204505 of Sprint 952, was never merged and its stories are not on main. Compare with current main after Sprint 968, port what is still missing.
- `sprint-945-research` in the umbrella (literature, protocol, catalog) was never merged.
- Two local git commits from 2026-12-22 (push of HEAD; ls-remote --symref): confirm main covers them, or port.
- The hosted repository's main has 11 commits that dev does not have: merge them into dev before the freeze.
- Pins: bash, yoke and ycode still name the coreutils head before 15a54756; outpost and ycode name older yoke heads.
- Clean working copies and old sprint workspaces on the dev box: remove those with nothing local; keep and report the rest.
