---
id: 0a7fbaef1ad6
kind: bug
title: The release check for model bands accepts old bands when bashy git runs it
seq: 1798146238
status: todo
priority: p1
labels:
    - release
created: 2026-12-29T08:47:00.94467Z
---

Found 2026-12-29 in Sprint 998; there before it. scripts/check-seed-bands.sh in bashy reads the date of the last major tag with git for-each-ref --format='%(creatordate:short)'. bashy git refuses that format (exit 128, 'unsupported ref format') and the script hides the error with '|| true', so no date is compared and old bands pass. scripts/test-check-seed-bands.sh is red for this reason ('expected failure: v2.0.0'); with real git the date is read correctly. Fix: do not hide the error; serve creatordate:short in bashy git (belongs with 5a084343092b).
