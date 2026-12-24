---
id: e47358d9005a
kind: bug
title: 'Storefront starter: ordinary wishes fail the shop''s own tests, the one it advertises included'
seq: 5174
status: done
priority: p1
created: 2026-12-24T07:40:05.323069Z
assignee: claude-fc54dc6e
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T08:39:34.441295Z
closed_by: codex-gpt6.3-astra
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T08:38:12.759231Z
---

The unchanged starter passes, but three ordinary wishes are refused by bashy shape verify (checks/go.bsh). (1) Add a fourth item to cmd/server/catalog.json: TestCLIFacets (cli_test.go) and TestTodayRowsPerFacet (facets_test.go) expect '3 items in stock'. (2) Add Sunday to the hours: TestBookingHoursAndCapacity (main_test.go) expects Sunday to be closed. (3) Activate the clerk facet, the wish that the app itself tells a dormant clerk to make: TestCLIFacets, TestBlueprintResolve, TestConsoleFacetsCRUD, TestActivateDormantFacet and TestTodayRowsPerFacet expect it to be dormant. Root cause: the tests read the owner's real catalog.json and facets.json and hold their values, so an owner cannot change the data the starter exists for. The tests should bring their own data. spec/CONTRACT.md also says the shop is closed on Sundays and needs the same look. Also: verify and approve print only 'verification failed' and 'not every required check passed', without the name of the check (same area as 9217e6f4a289). Found while running the storefront example for docs/software-shaping.md in Sprint 972.
