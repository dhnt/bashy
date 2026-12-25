---
id: 55f7ccc649cc
kind: bug
title: 'ln -f, mv: three cases lose a file and report success; same-named files are overwritten'
seq: 1798146018
status: doing
priority: p0
labels:
    - coreutils
created: 2026-12-25T01:28:53.841178Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Two bugs in coreutils, not options. Both lose a file and report success. Found 2026-12-24 while comparing with GNU coreutils 9.13; not started.

1. In an empty folder: echo keep >a; ln -s a l; ln -f l a
   Seen: a becomes a link to itself, its content is gone, exit 0.
   Expected: a untouched, exit 1, "'l' and 'a' are the same file".

2. In an empty folder: mkdir p q d; echo one >p/a; echo two >q/a; mv p/a q/a d
   Seen: d/a holds "two", p/a and its content are gone, exit 0.
   Expected: d/a holds "one", q/a stays, exit 1, "will not overwrite just-created 'd/a' with 'q/a'". cp and install also overwrite here, but their sources survive.

3. In an empty folder: echo data >a; ln -s a l; mv l a
   Seen: a becomes a link to itself, its content is gone, exit 0.
   Expected: both untouched, exit 1, "'l' and 'a' are the same file".

## Confirmed 2026-12-24

p0, owner: a tool that loses a file and reports success is serious. All three were reproduced on current main and on rc.60. The Mac's own `mv` also loses the file in cases 2 and 3; its `ln` fails in case 1 but the file is gone too. GNU 9.4 refuses 2 and 3 but still loses the file in case 1; 9.13 refuses all of them. Older than rc.60, not a regression.

Fix: check before anything is removed. Refuse when source and target are the same file through a link; refuse to overwrite a file this same command just made (`mv`, `cp`, `ln`, `install`). A red-first test per case. POSIX behaviour otherwise unchanged.
