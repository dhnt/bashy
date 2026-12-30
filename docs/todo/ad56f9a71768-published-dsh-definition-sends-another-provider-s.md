---
id: ad56f9a71768
kind: bug
title: Published dsh definition sends another provider's key to DeepSeek
seq: 1798146254
status: done
priority: p0
labels:
    - security
created: 2026-12-29T12:16:01.841913Z
assignee: claude-5f458b67
sprint: 998
sprint_id: cd3cf901-0d71-5736-a85b-a7553c2a273f
sprint_title: 'Fleet catalog in its own repository (phase 1: refactor)'
closed: 2026-12-30T02:14:55.537403Z
closed_by: claude-5f458b67
---

When dsh runs with a model of another provider (for example Kimi), the published definition (fleet 3dde439, also rc.63) puts that model's key into DEEPSEEK_API_KEY as well, and dsh sends it to api.deepseek.com to list models. Seen with a real key on 2026-12-29, confirmed with a fake key: 'model listing from api.deepseek.com failed, HTTP 401'. Repaired in the story 3 candidate: the setup turns the DeepSeek parts off and unsets the variable when the model has its own address; a fake key then goes only to that address. Until it is released: do not run dsh with a model of another provider. Accept: a test runs the setup with a fake key and DEEPSEEK_API_KEY is empty afterwards; the repair is in the released catalog.
