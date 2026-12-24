---
id: 43760305b720
kind: bug
title: 'profile card: C1 control characters, tabs and bidi overrides pass the plain-text check'
seq: 5150
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T03:36:12.901758Z
---

plain() in yoke pkg/social/card/offer.go refuses only CR, LF, NUL and ESC. A card made by another person can still carry U+0080 to U+009F (U+009B starts a control sequence in some terminals), a tab, and direction overrides (U+202A to U+202E, U+2066 to U+2069) in any field. Checked 2026-12-23 at yoke eb58b9ea with links; the function is the same for name, bio, tags, mails and agents. A name or link can then look different from what it is.

Expected: one check for all fields refuses control characters (unicode.IsControl) and direction overrides at write; a stored card stays readable and the output replaces or hides such text. Ordinary right-to-left text and emoji stay allowed. A bio with several lines: keep today's rule.
