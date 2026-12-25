---
id: 4c6ac09bd878
kind: bug
title: 'macOS: the public install.sh one-liner stalls or spins on a dev box with a running outpost (agent session); passes on a clean macOS host'
seq: 5023
status: done
priority: p0
labels:
    - install
    - darwin
created: 2026-12-22T07:02:30.936245Z
closed: 2026-12-25T00:05:36.056791Z
---

rc.59 post-publish QA, 2026-12-22. On the dev box (agent session; sh is a shell function running bashy; outpost from ~/.local/bin running; 925 processes), the served install.sh (sha256 081e12a6..., identical to dhnt.io/install.sh, unchanged since 2026-12-09) failed three ways: piped into sh it stalled after extraction (report_other_users); under /bin/sh from a file with a local mirror it spun 10+ min with no output; under /bin/sh -x it ran the upgrade steps (outpost moved aside and its supervisor stopped; the installer restored it). On the macOS QA host (fresh /bin/sh session, ~/.local/bin outpost not running) the same script with the same published archive from a LAN mirror passed in 15 s (rc.52 -> rc.59). Ruled out: an EXIT trap firing in pipeline subshells (5-line repro under /bin/sh: fires only at exit); rc.59 binaries (they ran correctly on the passing path). Not named: the command that spins on the dev box; the running-outpost stop path was not reproduced on a QA host. rc.57 Latest uses the same script, so it is equally exposed. Classification: UNRESOLVED; venue-confined so far. Next: reproduce on a macOS host with ~/.local/bin outpost running and 900+ processes, with -x and timestamps. Related: 'bashy self install --allow-downgrade' of the same build fails because the running outpost refuses a same-build replacement, so bashy is not replaced either.

2026-12-24, rc.60, cause found on a developer Mac: `report_other_users` in install.sh expands the pattern `/home/*/.local/bin/outpost`. On macOS `/home` is an automounter map (auto_home); on this Mac opening it blocks for minutes (stack: opendir, open; no CPU used; `ls /home` alone blocks too). With that one pattern removed the installer goes on at once. Clean Macs answer quickly, which is why QA never saw it.

Second fault, same script: `trap 'rm -rf "$tmpdir"' EXIT HUP INT TERM` removes the work folder on a signal but does not exit. A person who presses Ctrl-C during the wait lets the script go on without its files: it stops the running outpost, fails, and puts the old one back.

Fix: do not look in /home on Darwin; exit after the clean-up on a signal; print one line before a step that can take long. Tests: a blocked directory in place of /home, and a TERM during the first phase leaves everything untouched. The published install.sh and the copy served by the site both need it.

Fixed 2026-12-25 UTC: outpost ef050d5 and 6f25960. The installer no longer opens /home on macOS, and a signal ends it at once (a moved-aside outpost is put back first). install_test.sh passes on macOS and Linux; the served dhnt.io/install.sh equals the new file.
