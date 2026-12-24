---
id: 71169abfba60
kind: feature
title: 'Tray: Today menu item, first in the menu (patch ready; first change after the rc.60 push)'
seq: 5226
status: todo
priority: p1
labels:
    - tray
reporter: owner
created: 2026-12-24T19:21:01.536235Z
---

Owner request, 2026-12-24: add a Today item to the tray app, and make it part of the bashy release. The rc.60 release supervisor placed it in the NEXT release, as the first change after the rc.60 push.

Ready, not committed: `$BASHY_HOME/handoff/tray-today-item/tray-today-item.patch` (default home `~/.bashy`), 5430 bytes, base qiangli/bashy e1a837fb (base.txt beside it). It applies to a fresh clone of that base.
Scope: examples/tray (main.go, one test, README) and the tray kb page. No pins.
Behavior: Today is the first item, opens the local Today page in the tray window, and is disabled with "service not running" while the apps console does not answer, like Apps.

Evidence, macOS arm64 only: gofmt clean, go vet, 15 tray tests and the build pass. The menu itself has not been looked at on any OS.
Remaining: rebase to current heads; run the tray tests on Linux and Windows; see the item in the menu; commit with trailers. On the owner's machine remove the interim Today entry from tray.yaml, or it shows twice.
Later: the redesigned Today page with assistant chat should keep this address.
