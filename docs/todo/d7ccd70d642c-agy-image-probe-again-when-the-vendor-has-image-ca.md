---
id: d7ccd70d642c
kind: task
title: 'agy-image: probe again when the vendor has image capacity, then register'
seq: 5151
status: todo
priority: p3
reporter: claude-fc54dc6e
created: 2026-12-24T03:39:18.202758Z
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

## Next

One more probe when the vendor has capacity, credits still off:

    bashy vendor-features probe examples/vendor-features/records/agy-image.yaml --yes --expect 'image\.(png|jpg|webp)' -- "a plain blue circle on a white background"

Pass: merge the record and add it. Asked for credits, or quota used up: record it as unavailable without credits.
