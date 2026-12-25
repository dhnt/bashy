---
id: 55f7ccc649cc
kind: bug
title: ln -f and mv lose a file with exit 0 in two cases
seq: 1798146018
status: todo
priority: p1
labels:
    - coreutils
created: 2026-12-25T01:28:53.841178Z
---

Two bugs in coreutils, not options. Both lose a file and report success. Found 2026-12-24 while comparing with GNU coreutils 9.13; not started.

1. In an empty folder: echo keep >a; ln -s a l; ln -f l a
   Seen: a becomes a link to itself, its content is gone, exit 0.
   Expected: a untouched, exit 1, "'l' and 'a' are the same file".

2. In an empty folder: mkdir p q d; echo one >p/a; echo two >q/a; mv p/a q/a d
   Seen: d/a holds "two", p/a and its content are gone, exit 0.
   Expected: d/a holds "one", q/a stays, exit 1, "will not overwrite just-created 'd/a' with 'q/a'". cp and install also overwrite here, but their sources survive.
