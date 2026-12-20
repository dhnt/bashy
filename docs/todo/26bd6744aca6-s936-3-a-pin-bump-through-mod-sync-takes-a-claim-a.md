---
id: 26bd6744aca6
kind: feature
title: S936.3 a pin bump through mod sync takes a claim and a second bumper is told who holds it
seq: 4893
status: done
priority: p2
created: 2026-12-19T15:24:30.69982Z
assignee: pool-cpyrvqfmzydyuqnu
sprint: 936
sprint_id: 767f98b7-666e-59a1-823a-761a9e7208e0
sprint_title: 'Concurrent work in the same repositories: a workspace for the manager, an overlap report, claimed pin bumps, one kb page'
points: 2
closed: 2026-12-20T04:21:50.986722Z
closed_by: pool-cpyrvqfmzydyuqnu
submitted_by: pool-cpyrvqfmzydyuqnu
submitted: 2026-12-20T04:21:49.552749Z
---

Seen 2026-12-19: Sprints 934 and 935 both bump the bashy and umbrella pins on the same day; the only ordering was a note written by hand. The claim tool was built for this (its help describes one session sweeping another's staged submodule pins into its commit), and the project rule says to take a claim on a pin bump, but nothing asks for one.

Review at yoke `798268aa` found no consumer hold in Workspace.Sync. Manual pin checks are tracked in `029ff213`.

Wanted: `bashy mod sync` takes a claim on the consumer it is about to change for the length of the bump and releases it after; when another holder has it, it refuses, names the holder and its intent, and gives the command to wait or to see the claim. A bump done by hand is told the same by the existing commit-time check if there is one; if not, that is a finding to file, not part of this story.

Must keep working: `mod sync` with no other agent present behaves as now; `mod drift` stays read-only.

Tests: unit with two holders. Acceptance: the second `mod sync` on the same consumer exits non-zero with the holder's name and the next command.

## Serialize edits to each consumer with the existing claim mechanism.

1. Hold the consumer before the first write through the last.
2. A rival fails before editing with nonzero status, holder, intent and next command.
3. Release a newly acquired hold on success and error. Preserve a hold already owned by the caller.
4. Keep uncontended sync and independent consumers working.
5. Drift remains read-only.
6. Preserve the Sprint 938 eligibility rules for resource claims linked to stories.
