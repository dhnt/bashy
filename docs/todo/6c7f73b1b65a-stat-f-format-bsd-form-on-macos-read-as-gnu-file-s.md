---
id: 6c7f73b1b65a
kind: wish
title: stat -f FORMAT (BSD form) on macOS read as GNU --file-system
seq: 4788
status: todo
priority: p3
labels:
    - coreutils
created: 2026-12-18T00:19:53.584513Z
---

Wish, one sighting 2026-12-17 on the macOS dev box: an agent wrote stat -f '%Sm' -t '%m-%d %H:%M' DIR (the BSD stat form native to macOS) to print a modification time; bashy's stat took -f as GNU --file-system and failed with 'cannot read file system information for %Sm'. The hint suggested -c. Expected: on macOS, accept the BSD -f FORMAT / -t TIMEFMT form, or say in the error that this is the BSD form and give the GNU equivalent (stat -c '%y'). Task: sizing old /private/tmp folders for a disk cleanup.
