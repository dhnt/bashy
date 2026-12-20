---
id: e72d53deacea
kind: chore
title: 'Gate host: storage on separate virtual disks, a smaller OS base, and image retention'
seq: 4937
status: todo
priority: p1
labels:
    - release
reporter: claude-fable5.2
created: 2026-12-20T18:58:54.014044Z
---

Owner direction, 2026-12-20: use virtual filesystems for cache, archive and evidence, and a smaller OS base image, so that several instances can run on the gate host.

Finding that led to it (release build of v1.0.0-rc.58-dev, same day): the gate host's single Linux disk (about 1 TB) was 99 percent full and the release preflight refused to start (needs 7 GB free). A bashy release build uses about 3.4 GB of working space. The rest was accumulation with no retention rule: 244 container images (201 tags of the hosted control-plane image, 100 of the satellite image, one kept per build), container storage 342 GB, root caches 153 GB, evidence 107 GB. Six release runs added 28 GB to the build-cache volume.

Second finding: the Linux VM stops when no session is open, and a command arriving during stop or start hangs instead of failing. A keep-alive session worked around it.

To decide in planning (prior art first): which stores move to their own virtual disks (container storage, build caches, evidence, archive); a retention rule per store (for example keep the last N image tags per repository); the smaller base and how instances share read-only caches; whether the VM idle stop is configured off for the gate.

Capacity (owner, 2026-12-20): the gate host has 128 GB of memory, so four instances of 32 GB each fit, and each is still larger than the first dev box.

Check in planning: today the Linux side is one VM limited to about 31 GB; all distributions under it share that one VM, kernel and memory limit. Four instances with 32 GB each therefore need either four separate VMs or a raised limit with per-instance limits inside one VM. Confirm against the installed version's documentation before choosing.

Requirement (owner, 2026-12-20): the gate is rebuilt from a provisioning script, with no hand-built state, so deleting and rebuilding an instance is routine. Anything that must be kept permanently does not live on the VM: it is pushed to git or saved to the owner's drive.

Cleanup done 2026-12-20 on the owner's go: the Linux disk went from 951 GB used (4.8 GB free) to 664 GB used (292 GB free). Removed: 335 old image tags, eight test accounts (one of 108 GB), /srv entries untouched for more than 7 days, 19 closed-sprint work folders, five closed-sprint lane cache volumes and 25 unnamed volumes; on the Windows side two stopped container VM disks (95 GB) and eight closed-sprint folders (67 GB). The Linux virtual disk file is still 1,001 GB on Windows until it is compacted with the VM shut down.

Network, measured the same day: the gate host is on Wi-Fi at a 144 Mbit/s link rate and delivers about 7 MB/s both to the internet and to the dev box. A wired gigabit port would be about 15 times faster. Physical fix; check it once from the new machine.
