---
id: f8d8abd328e5
kind: enhancement
title: Keep test-bash-gate evidence outside the checkout
seq: 5160
status: todo
priority: p3
labels:
    - bash
reporter: codex-gpt6.3-astra
created: 2026-12-24T05:57:09.529128Z
---

Cleaning a gate checkout can erase the last green fixture inventory. Have bashy dag test-bash-gate save each mode’s evidence JSON and raw log outside the checkout, identify the Bashy commit and Bash pin, and print where the files were saved. Verify that after removing the checkout, both inventories and failure names can still be read and used for the next comparison by mode. A later failed run must leave the last green evidence intact.
