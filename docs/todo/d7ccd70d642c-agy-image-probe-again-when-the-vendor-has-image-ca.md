---
id: d7ccd70d642c
kind: task
title: 'agy-image: probe again when the vendor has image capacity, then register'
seq: 5151
status: done
priority: p3
reporter: claude-fc54dc6e
created: 2026-12-24T03:39:18.202758Z
closed: 2026-12-24T06:29:30.535605Z
---

Follows story 974b33f2e8ed, which is closed. The owner allowed one test with AI credits off (2026-12-24).

## Result (2026-12-24, agy 1.6.0, claude-fc54dc6e)

| Check | Outcome |
|---|---|
| Use AI Credits (`useG1Credits`) | absent, so off; not changed; agy reports 0 credits |
| Plan quota | not used up |
| Probe, one small image | failed after 22.7 s, no file |

- Cause: the vendor's image model answered HTTP 503, "No capacity available". agy asked for no credits and no purchase.
- agy did reach its image tool, through its own image-generator helper. Not shown yet: the image file being copied into the run folder under agy's sandbox (`--mode auto`).
- The record needed no Go change. It is on bashy branch `feat/agy-image-record`, not merged and not registered.
- It declares spend, so each call needs `--yes`: with that setting on, a run past the plan's quota takes credits.

## Second probe (2026-12-24 04:48 UTC, agy 1.6.0, credits still off)

Passed in 71.6 s: one real 1024x1024 JPEG, saved in the run folder under agy's own sandbox, matching the request. No credits, purchase or quota message. The first failure was the vendor's capacity.

- The record that passed is unchanged on bashy branch `feat/agy-image-record` (`0aea2569`), shipped as an example record like `claude-review`.
- `vendor-features add` accepts it in a scratch command store. A call without `--yes` is refused, because it declares spend.

## Next

None. Merged to bashy main as a7e3d26a (example record only, not registered on any machine).

## Also from story 974b33f2e8ed: claude-calendar (2026-12-24 06:28 UTC, claude 2.1.355)

Passed in 5.2 s, after the owner signed in to the connector again: a count-only request, answered by the connector with a number. It was unavailable before only because of that sign-in. The record is unchanged and already on bashy main as an example.
