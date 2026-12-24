---
id: 0ab76e55e0fb
kind: bug
title: bashy tar refuses --format (ustar, gnu, posix) and -H
seq: 1798145996
status: todo
priority: p0
labels:
    - tar
    - coreutils
created: 2026-12-24T21:04:12.673657Z
---

For after v1.0.0-rc.60. Seen 2026-12-24 on macOS arm64, installed bashy.

Typed: `tar -C pack --format ustar -cf - .`, piped to gzip.
Result: `tar: --format=ustar is not supported by pure-Go coreutils — see 'tar --help' for the supported subset`. The same for `--format=ustar`, `--format=gnu` and `--format=posix`; `-H ustar` fails with `unknown shorthand flag: 'H' in -H`.

In GNU tar: `-H FORMAT`, `--format=FORMAT` choose the archive format when creating: gnu, oldgnu, pax (also posix), ustar, v7. bsdtar has `--format` too (ustar, pax and others).
Task: pack a folder with test programs on a Mac so that tar on another system unpacks it without extra headers.
Workaround used: the system's /usr/bin/tar.

Wanted: --format and -H for creating, at least ustar, gnu, pax and posix (Go's archive/tar writes all of them); a file that does not fit the chosen format (ustar: long names, over 8 GiB) fails with its name and the format that can hold it; one test per format, read back by the system's tar. The refusal text today names no fix, only the help page.
