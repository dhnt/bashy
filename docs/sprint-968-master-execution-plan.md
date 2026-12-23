# Sprint 968: clear system stats on the sprint board

Status: created on 2026-12-23 at the owner's request. Hosts by role.

## Goal

The system stats on the sprint board show each number once, in one image, and
warn only with a reason.

## Stories, in order

| # | Story | Pri | Pts | Work |
|---|---|---|---|---|
| 1 | `d1811b8bfcde` one image per stat, no second CPU, memory and disk block | p1 | 2 | `pkg/webconsole/artifact/stats.js`, `board.js` |
| 2 | `efe08aa2d450` the numbers are right and say why when they are not | p1 | 3 | `pkg/board/gauges.go`, `gauges.yaml` and their inputs |

Story 1 is what the owner asked for and is delivered first, on its own. The two
stories touch different files. Causes and exact scope are on the stories.

## Rules

- One shared part (`stats.js`), no page copy. The gauge record keeps its shape.
- Cause before fix, each fix with a test that failed before it.
- Work in an own clone from the current yoke head, never in the shared checkout.
- Yoke only. The bashy pin bump waits for the holder of `pin-bump-yoke`.
- No new gauges, no new library, no restyling of the rest of the page.

## Prior art

The part, its record and its tests exist. The work removes duplicates and
corrects readings. No outside code, no new security surface.

## Checks

Focused `pkg/webconsole` and `pkg/board` tests; the browser tests (tag
`verifydom`) on the gate host under its claim; before and after pictures, wide
and narrow, light and dark. The agent-identity judge does not apply: neither
`pkg/bus`, `pkg/principal` nor the front door changes.
