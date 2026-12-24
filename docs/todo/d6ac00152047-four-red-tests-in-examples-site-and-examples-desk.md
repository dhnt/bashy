---
id: d6ac00152047
kind: bug
title: 'Four red tests in examples/site and examples/desk: old source folder, and the form''s outdated core digest'
seq: 5189
status: done
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T08:26:48.103165Z
assignee: claude-opus5.6
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T15:26:20.266718Z
closed_by: codex-gpt6.3-astra
submitted_by: claude-opus5.6
submitted: 2026-12-24T11:54:10.363894Z
---

Owner's rule 2026-12-24: known red tests are fixed before the release, not postponed.

Red on bashy main, found by the 972 manager:
1. examples/site TestSiteShapingLifecycle
2. examples/desk TestDeskRegisterScriptsUsePublicShapedAppPath
3. examples/desk TestDeskToolsForkAndRollback
   All three expect <home>/src/NAME; the product writes <home>/src/local/NAME since 2026-12-12 (yoke f8b43cc3, bashy 91da447f). Check that no script or program of site and desk itself still reads the old folder, as the website did; if one does, fix the product.
4. examples/desk/form TestCoreDigestMatchAndMismatch: the core digest pinned in form/shaped.json is not the digest of form/server. Find the commit that changed the server without the pin (the gofmt pass 5d70ecda is a candidate), show the change is harmless, then pin the new digest. Check whether a person using the form example meets a refusal because of it.

Why nobody saw it: say which lane should have run these and make the normal bashy test target or the release gate run them, so the next move cannot go unseen. Also run every other examples package once and list what is red.

Accept: all four red before and green after; every examples package green or named here with its cause; the lane that now runs them named.
