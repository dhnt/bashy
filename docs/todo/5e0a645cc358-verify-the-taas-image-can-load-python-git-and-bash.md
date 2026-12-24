---
id: 5e0a645cc358
kind: bug
title: Verify the TaaS image can load Python, Git and Bashy before starting the scenario
seq: 5142
status: todo
priority: p1
created: 2026-12-24T01:19:58.309444Z
---

The locked image lacks the ELF loader used by the lane tools. Provide a compatible image or stage the loader and libraries in the gate fixture and check each executable before running. Preserve the locked image check and disabled networking.
