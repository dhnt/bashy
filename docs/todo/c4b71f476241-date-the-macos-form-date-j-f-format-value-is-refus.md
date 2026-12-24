---
id: c4b71f476241
kind: bug
title: 'date: the macOS form date -j -f FORMAT VALUE is refused'
seq: 5167
status: todo
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T06:10:57.435176Z
---

Agent wrote on a Mac: date -j -f '%Y-%m-%d %H:%M' '2026-12-24 00:50' +%s
Got: "date: unknown shorthand flag: 'j' in -j" and no way forward in the error.
Expected: the epoch seconds, as macOS date prints. Task: wait until a given time.
Same family as 596681296baa (date -v). If BSD forms stay out of scope, the error should name the GNU spelling that works: date -d 'YYYY-MM-DD HH:MM' +%s.
