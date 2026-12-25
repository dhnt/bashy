---
id: daa0d11b741d
kind: bug
title: bashy tar refuses --transform (GNU tar)
seq: 5196
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T09:09:37.924669Z
---

Seen 2026-12-24 (an agent building release evidence, 09:09Z). `--transform=EXPRESSION` (alias `--xform`) is documented GNU tar: a sed replacement applied to member names on create, list and extract. bashy tar answers "unknown flag".

Owner rule: a refused legitimate flag is fixed in the applet, with a test per flag against the real tool's behaviour. Do it together with fdf67f72 (--no-same-owner, --no-same-permissions). First work after rc.60: a new tar feature goes in after the freeze, not days of testing before it.

Mind: on extract the path safety check must run on the name AFTER the transform, or a crafted expression writes outside the target folder.
