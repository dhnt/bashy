---
id: 6c1a7a7c3ca2
kind: bug
title: 'Other starters: ordinary owner changes may fail their own tests, as the storefront''s did'
seq: 5188
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-24T08:23:46.245958Z
---

professional and artisan open their tests with the owner's embedded data (openPractice(assets, ...), openStudio(assets, ...), assets.ReadFile("facets.json")), the pattern fixed for storefront in e47358d9005a. Not reproduced yet; household and club not looked at. Fix as there: the tests and the contract use a shop of their own under spec/, and one test checks the owner's data against rules.
