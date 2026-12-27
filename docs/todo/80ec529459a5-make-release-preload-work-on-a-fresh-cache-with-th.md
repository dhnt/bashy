---
id: 80ec529459a5
kind: chore
title: Make release preload work on a fresh cache with the locked build image
seq: 1798146104
status: todo
priority: p2
created: 2026-12-26T21:08:11.45569Z
---

Since S990.3 the locked rc.52 build tool still looks for optional adapters that moved out of the main checkout. In a fresh build cache the checksum command failed to build and signed runner preload reported an apparent pin mismatch. Warming the adapters from the matching rc.52 sources restored the correct digest and signed runner verification without changing the candidate or image. Update the locked image or automate this in the release runbook. Verify a cold preload, matching checksums, signed runner validation and offline verification without manual steps.
