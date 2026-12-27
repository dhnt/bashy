---
id: 9ef9d04a2551
kind: bug
title: 'Built-in tools 1: refuse every option that is ignored or approximated'
seq: 1798146022
status: todo
priority: p3
labels:
    - coreutils
created: 2026-12-25T01:38:06.373483Z
---

Known: rm --one-file-system, sort --debug, install --strip-program, cp and mv -Z, cp/mv/ln/install --backup=CONTROL (numbered run twice loses the older copy; an unknown value succeeds), stat -f on macOS. Go through all built-in tools once. Display-only options may stay on a listed exception. No new option. One table test. Plan: docs/plan-one-rule-for-built-in-tools.md

## List (2026-12-24, no code changed)

How: every option in our `--help` for 103 tools was run with valid and invalid values beside GNU (coreutils 9.13, grep 3.12, sed 4.10, findutils 4.11, diffutils 3.12, tar 1.35, gzip 1.15) on the Mac; the suspects were then run once more by hand. Each line is one thing to refuse or to correct.

### Wrong, and it can cost data or a result

- `tar -h`: prints the help, exit 0, writes no archive (GNU: follow links).
- `cp --backup=CONTROL`: every value makes one simple backup; an unknown value succeeds.
- `cp`, `mv`, `install -S SUFFIX` alone: no backup is made (GNU makes one). `ln -S`: the same.
- `cp -s -R DIR NEW`: writes links that point nowhere (GNU refuses).
- `cp -a`, `-d`, `--preserve=links`: hard links become separate copies.
- `truncate -o`: counts 512-byte units, not the file's block size.
- `chmod -P FILE` and `chmod -R` on a link: nothing changes, exit 0 (check against POSIX before touching).
- `sort --batch-size`, `--buffer-size`, `--parallel`, `-T`, `--compress-program`: any value is accepted, `bogus` too.

### Ignored

- `rm --one-file-system`, `rm -o`.
- `sort --debug`.
- `install -s`, `--strip-program`, `-P`; `-U` is not a GNU option.
- `cp --preserve=xattr`, `--preserve=context`.
- `mv --context=VALUE`: the value is dropped. `cp`, `mv`, `install`, `mkdir`, `mkfifo`, `mknod -Z`: no effect, as GNU behaves without SELinux.
- `ls -Z`, `ls --context` (also `dir`, `vdir`).
- `id -A`, `-P`, `-Z`, `--context`, `-p`; `id -z` without `-n`, `-u`, `-g` or `-G`.
- `fmt -q`, `-x`, `-m`, `-P`, `-X`, `--exact-prefix`, `--exact-skip-prefix`: all seven; none is a GNU option.
- `pr -J`.
- `stdbuf -i`, `-o`, `-e`: only set `_STDBUF_*` variables that none of our tools reads, so buffering does not change (from the code).
- `ptx -R`, `-F`, `-S`, `-G`.
- `pinky -w`; `who --lookup`.
- `more -d`, `-l`, `-f` when output is not a terminal (the help says not supported).

### Approximated

- `stat -t`: mode in octal, not hexadecimal; device numbers and birth time differ. `stat -f`: type is always `unix`, ID always 0.
- `join -z`: still splits fields as if lines ended in newline. `cut -z`: the last NUL is missing.
- `tac -b`: the separator stays after the line.
- `tail -n 0` and `-c 0` with several files: prints the headers.
- `grep -A 0`, `-B 0`, `-C 0`: no `--` between groups.
- `ls --block-size=M -s`: the unit letter is missing. `ls -T`: ignored.
- `chmod -v`, `-c`: does not name the old mode. `chown -v`, `chgrp -v`: no owner name. `install -v`: does not say what it removed.

### Accepted though invalid

- `ls --color=bogus`, `--hyperlink=bogus`.
- `split -t ab`, `numfmt -d ab`: more than one character.
- `env -C DIR` without a command.
- `touch -h NEW`: creates the file.

### Not GNU options, but they work

`seq -t`, `cksum -r`, `cksum -s`, `pr -p` (POSIX), and long names made for our own parser, such as `ls --long`, `chmod --H`, `od --hex-int`, `du --megabytes`. No wrong result was seen; keep or drop is a decision.

### Display only, may stay on the exception list

`cp`, `mv`, `rm -g/--progress`; `ls --color`, `--hyperlink` with a valid value; `ls -T`.

### Right already

`stat -f FORMAT` follows GNU (`-f` is the file system) and fails with an error on the Mac's own form. `cat -u`, `touch -f`, `install -c` are documented by GNU as ignored.

### Added 2026-12-24 (second reading of the code, Sprint 982)

- `cp --reflink=WHEN`, `cp --sparse=WHEN`: the value is checked, then never used.
- `shred -x`, `split -u`: read, then never used.

### Refused or corrected in Sprint 982 (story 92bc657ded13); not to do again

`tar -h` and `-V`; `--backup=CONTROL` of `cp`, `mv`, `install`; `-S` without `-b` of `cp`, `mv`, `install`, `ln`; `rm --one-file-system` and `-o`; `cp -a`, `-d`, `--preserve=links` when the source has hard links; `cp -s -R` with a relative source.

### Not covered

- `sort` against GNU: that build does not start on this Mac. Its lines above are from our output and our own help text.
- `split -C`, `shred -x`, `chcon`, `runcon`: no usable comparison.
- Plain output of `fmt`, `ptx`, `pinky` and `pr` differs from GNU without any option, so their options were judged only by hand.
- The other tools were only read, not run beside a reference: the POSIX-only ones (`pax`, `awk`, `ed`, `bc`, `ps`, `file` and others), and in yoke all but `tar` and `gzip` (`jq`, `tree`, `which` and others). `dd` operands: only a few tried, no fault seen.
- Linux and Windows.

## Kept as backlog, 2026-12-26

Sprint 981 is closed. The lines under "can cost data or a result" were handled in Sprint 982 (92bc657ded13); tried again on the release candidate: `cp --backup=CONTROL`, `cp -S` alone, `cp -s -R`, `cp -a` with hard links, `tar -h` and `rm --one-file-system` refuse with an error. Still open and harmless: options accepted and ignored, for example `sort --debug` and `sort --parallel=bogus`; `truncate -o` counts 512-byte units. The places where `bashy git` still starts a system git are listed in e750b562bfee.
