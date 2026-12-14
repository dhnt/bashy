---
id: 5a9659c5f9cf
kind: bug
title: 'sprint board brief: the story brief is cut at the first period inside a version number (v1.0.0 becomes v1.)'
seq: 4351
status: todo
priority: p2
created: 2026-12-14T00:37:33.542812Z
---

Sprint 856 follow-up, 2026-12-13, seen on the real sprint page. yoke pkg/weave todoBrief takes the first sentence by the first '.', '!' or '?', so a body starting 'the official v1.0.0 release ...' yields 'the official v1.'. End a sentence only at punctuation followed by a space or the end of the text. Rides the next yoke change; one unit test with a version number and one with a decimal.
