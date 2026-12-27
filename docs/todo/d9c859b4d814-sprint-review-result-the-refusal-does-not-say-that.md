---
id: d9c859b4d814
kind: bug
title: 'sprint review-result: the refusal does not say that --defect cannot be used with --story'
seq: 1798146063
status: todo
priority: p3
created: 2026-12-25T21:41:20.720278Z
---

Seen 2026-12-25: --story ID --verdict request-changes --commit SHA --defect FILE:LINE is refused with 'use --story ID or --run REPO#ID with --verdict approve or request-changes', which is what was given. Expected: name the option that does not fit, or keep the locations with the story verdict. Workaround: leave --defect out and give the locations in a comment.
