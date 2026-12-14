---
id: 31ead851e0fb
kind: test
title: 'ID.11 the airgap/contained gate runs on every merge again (red since rc.23, not run since rc.28): bashy as the only userland, no PATH scrub'
seq: 4194
status: done
priority: p1
labels:
    - independence
    - gate
created: 2026-12-12T16:14:23.393601Z
assignee: codex-e7fdbc75
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
depends:
    - db8299048e22
closed: 2026-12-14T21:37:47.693283Z
closed_by: claude-fable5.2
---

The bashy-only environment was not exercised for months, so gaps landed silently and surfaced together in the rc.52 contained build (install -o/-g, tar -J, git checkout -B / submodule / detached clone, fetch -o newline, rev-parse REV:PATH, strict sh built-in PATH rule, $0 anchor, jq adapter needing Go, purego dynamic linking). Revive the airgap image gate (Sprint 227 story) on the gate host per merge to main, plus the contained preflight; a regression shows the day it lands.

Gate host diagnosis. The installed mergegate matches 244fd754, the current poller source. The ledger ends at ccc94ac668f9. There was no active poller or automatic launch. The preflight refused a dirty releaseeligibility checksum file on a fresh checkout, corrected by 55601b8c. Use the existing gate driver and ledger, with one automatic poll every five minutes.

The first poll of 55601b8c inherited a test executable outside the runner PATH. Preflight correctly rejected it. The prior driver also needed host Git for first-parent log. Installed the verified 55601b8c executable as the sole runner PATH entry, matching BASHY. The host task Bashy-Merge-Gate invokes mergegate once every five minutes through WSL and skips overlapping starts. It uses the existing ledger, with GitHub status posting off. The older failed run remains in the ledger.

Scheduled gate on bashy main 398035fa, linux/amd64. Poller tests covered first-parent changes, locking, restart, ledger and backlog. TestSrcPinsMatchLinkedModules passed with GOWORK=off. Dist preflight with network disabled, sealed build, vet, tests and airgap all passed in 5m06s. Measured rows=446 works=368 present=6 offline-by-design=46 optional=25 fail=0. Document matches. A repeat poll exited 0 without rerunning the commit.
