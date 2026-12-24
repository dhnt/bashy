---
id: a5e459e61dae
kind: bug
title: 'Website starter: a granted approve scope makes every member''s scope on the page empty'
seq: 5180
status: todo
priority: p1
labels:
    - shaping
created: 2026-12-24T08:17:41.234783Z
---

examples/shaping/website/template/audience.go reads the app's shaped.json strictly but knows only the scopes edit and shape, and the top-level keys server, repair, tidy, properties, genie and scopes. yoke's manifest (pkg/shape/appserver/manifest.go) also has the scope approve (since rc.48) and the keys copy and data. When the owner grants approve, or the manifest has copy or data, the parser refuses the whole file and every member is shown with no scope on the page. It fails closed: nobody gains rights. Found by reading the code while repairing the group-shaping gate (Sprint 972, story 371212ab5203), not yet reproduced. Fix: accept the known keys (approve includes shape, which includes edit) and still refuse unknown ones. Tests: one per key, one that an unknown key is still refused. First after the release.
