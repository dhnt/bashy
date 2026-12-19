---
id: 111cb488f8f9
kind: task
title: 'S935.3 zcode runs GLM-5.4: model record, zcode agent, live launch'
seq: 4888
status: done
priority: p2
created: 2026-12-19T15:03:44.068629Z
assignee: muse-spark1.3
sprint: 935
sprint_id: 4d259b38-a49d-5c55-aaad-518cd9b56eda
sprint_title: Supervision credit and chain, and GLM-5.4 for zcode
points: 2
closed: 2026-12-19T16:39:07.99047Z
closed_by: muse-spark1.3
---

Owner, 2026-12-19: update the zcode models for GLM-5.4, released 2026-11-23.

What exists, read at yoke head (`pkg/fleet/baseline`): `models/glm-5.3.yaml` (family glm, band 4, key ref `zai`, coding-plan endpoint, 1M context), `models/glm-5.3-flash.yaml`, and the agents `zcode-glm-5.3` (holds the alias `glm`), `zcode-glm-5.3-flash`, `ycode-glm-5.3`, `opencode-glm-5.3`. `pkg/llmprice/table.go` has a row per GLM model. `glm-5.2` is retired with `replaced_by: glm-5.3`.

What is known from outside, 2026-12-19, secondary sources only (no vendor model card was found): the id is `glm-5.4`; it is offered to GLM Coding Plan seats; the standalone API is said to open after the vendor's own assessment; a 1M context and 128K output are reported by some sources and said to be unpublished by others.

Do, in this order:
1. Confirm at the source before writing a record: `GET /models` on the coding-plan endpoint lists `glm-5.4`, and one chat completion returns content (budget for reasoning tokens, as the 5.3 record warns). Read the vendor's model page for the context length. If the endpoint does not serve `glm-5.4` to this seat, record that on the story and stop; do not add a record that cannot launch.
2. Add `models/glm-5.4.yaml` (family glm, same endpoint, plan and key ref as 5.3; context length only as the vendor states it, else leave the 5.3 figure out and say so) and the agent `zcode-glm-5.4`. Seed the band at 4, the same as 5.3, marked seeded; no exam is part of this story.
3. Add the price row for `glm-5.4` only if the vendor publishes a rate; the coding-plan seat is flat.
4. Decide the alias `glm`: move it to `zcode-glm-5.4` only after step 5 passes. Keep `glm-5.3` and its agents; do not retire them.
5. Launch zcode once on `glm-5.4` through bashy and get one answer. Bind it in the pool on the dev box only if that works.

Not in this story: ycode and opencode agents for 5.4, a flash variant, a band exam, retiring 5.3. File each as a todo if wanted.

Acceptance: the catalog tests in `pkg/fleet` and `pkg/llmprice` pass; `bashy model verify glm-5.4` passes; one recorded live launch of `zcode-glm-5.4` answers; the endpoint check and its date are in the model record's comments.
