---
id: 70031ecfa9a7
kind: bug
title: bashy <tool> does not detect or repair a managed vendor pin that is too old for the vendor's default model
seq: 4380
status: todo
priority: p1
labels:
    - fleet
created: 2026-12-14T13:29:32.98677Z
---

Seen twice: claude pin 2.1.295 vs claude-fable-5-2 (2026-11-23) and codex pin 0.171.0 vs gpt-6.3-astra (2026-12-14, yoke 5c05aadf). Both times the vendor TUI showed 'model not supported', bashy reported nothing, and an agent repaired it by hand: read the vendor checksum list, wrote a host-local overlay under the bashy config tools directory (cli.managed.version + platform sha256), ran bashy agent verify --live, then re-pinned the yoke baseline and cascaded pins.

Cause: the managed pin is frozen by design (checksum-verified); an interactive launch hands the screen to the vendor CLI, so bashy never classifies the error; the bad-model probe exists only in agent verify --live; nothing compares the vendor's configured default model with what the pinned binary accepts.

Smallest fix, two parts:
1. Detect: on a vendor-default launch (and in bashy agent verify), ask the pinned binary for its model list and compare with the vendor config's default model. On a miss, fail loudly before the TUI opens, naming the cause and the repair command.
2. Repair: one command (for example bashy tool repin NAME [--version V]) that does what the agent did by hand: fetch the vendor's published checksums for the version, write the host-local overlay, run the live verify, and file a feedback record so the baseline pin is bumped. Moving to a new vendor binary is a policy decision: one approval through the approval chain, or a standing policy the owner sets.

Not in scope: auto-following vendor latest without a checksum, or using the PATH copy of the vendor CLI.
