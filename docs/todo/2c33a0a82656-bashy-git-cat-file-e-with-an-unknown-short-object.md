---
id: 2c33a0a82656
kind: bug
title: bashy git cat-file -e with an unknown short object name exits 1; host git exits 128
seq: 5008
status: todo
priority: p2
labels:
    - git
created: 2026-12-21T21:32:12.117379Z
---

Backlog since 2026-12-23 (from Sprint 952): refused, not wrong: the exit code differs for an unknown short name.

## Original

Sighting (rc.59 install verification, 2026-12-21, installed bashy fbace1c, yoke e0291806): in a repo with one commit, `bashy git cat-file -e deadbeef^{commit}` exits 1 with no message; host git prints 'fatal: Not a valid object name deadbeef^{commit}' and exits 128. With a full 40-hex unknown name the native engine matches host git (128). Scripts that tell 'missing object' (1) from 'bad name' (128) get the wrong branch. Fix in yoke git cat-file -e name resolution, with a native-vs-host test for a short unknown name.
