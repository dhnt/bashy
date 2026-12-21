---
id: 689518062f3d
kind: bug
title: bashy dag install of a newer source build moves the bashy home source back to the old release
seq: 4943
status: done
priority: p1
labels:
    - install
    - src
reporter: claude-fable5.2
created: 2026-12-21T08:46:02.395201Z
assignee: claude-opus5.5
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
closed: 2026-12-21T09:59:04.440876Z
closed_by: claude-opus5.5
---

Found 2026-12-21 on the new dev machine, by the agent building bashy from source there.

What happened:
- The installed bashy was a stamped release. A newer bashy was built from source (an unstamped build, version `dev`).
- The bashy home source had been moved forward to the new commit with `bashy src upgrade bashy <commit>`, as the warning text instructs, and `bashy sprint` then used the new helper.
- `bashy dag install` was run by the bashy on PATH, which was still the old release. Before running the targets, that old binary did its own first-use refresh and, being stamped, moved the home source back: "refreshing the source checkout ... to this release (NEW -> OLD)".
- The newly installed binary is unstamped, so it will not move the home source forward again. Result: the new binary runs helpers (such as `sprint`) built from the old source, and prints the "not at this release ... was not refreshed" warning on every call.

Effect: after a source build and install, commands served through a helper silently behave like the old release until someone runs `src upgrade` again.

Cause class: product defect in the source refresh rule (`internal/agentos/src_refresh.go` in bashy). Not yet root-caused beyond the log above.

Ideas, none chosen:
- the refresh never moves `pristine` to an ancestor of where it is;
- `dag install` runs the refresh with the binary it just installed;
- the default source build carries a stamp, so the installed binary refreshes on first use.

Related: todo f0cac0de (a repository sprint's state travels) depends on the helper being current on the new host.

## Progress, 2026-12-21

Fixed in bashy `0c32db74` on the owner's instruction (claude-fable5.2).

Cause, two parts:
- The refresh moved the home source to whatever commit the running binary was, backwards included. Now a checkout already past the binary's commit is left alone, with the reason and the command that moves it back on purpose (`bashy src upgrade bashy COMMIT`); `BASHY_SRC_COMMIT` still overrides.
- `dag install` (`tools/installbashy`) never ran the installed binary's `self refresh-src`, unlike `self install`. It does now. That explicit refresh fetches first when the build is unstamped, so a commit that is on origin's default branch counts as published; the first-use refresh still never fetches.

Tests, passed on the gate host: `TestRefreshSrcPinNeverMovesBack`, `TestSrcPinFetchForUnstamped`, `TestRefreshSourcePin`, and the existing source-refresh and self-install tests.

Left open: confirm on the new host that after `bashy dag build` and `bashy dag install`, with no `src upgrade` by hand, `bashy sprint` prints no "not at this release" warning.
