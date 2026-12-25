# Plan: one rule for bashy's built-in tools

Owner, 2026-12-24: "you need to reconcile so bashy is in a consistent state
because of the half cooked implementations of all those tools". No new options.

## The gap

Built-in tools grew option by option. Today a tool may do one of four things
with an option, and the caller cannot tell which:

1. work like the real tool;
2. refuse it (`tar --format`, `diff --exclude`, `df -g`, `date -v`), usually
   without naming what does work;
3. **accept it and ignore it**: `rm --one-file-system`, `sort --debug`,
   `install --strip-program`, `-Z` of `cp` and `mv`, `ls --color`;
4. **accept it and do something else**: `cp --backup=numbered` run twice keeps
   one backup and loses the older one; `cp --backup=bogus` succeeds;
   `stat -f FORMAT` is read as another option on macOS.

3 and 4 are the defects. 2 is acceptable when it is clear. In addition, tools
outside POSIX (git, tar, jq, gzip, stat and others) hide a complete system tool
with a partial one of ours.

## The rule

| Tool | Which one runs | Options |
|---|---|---|
| In the POSIX certification claim | ours, always | POSIX options are right. An extra option works, or is refused. |
| Outside POSIX (git, tar, jq and others) | ours, always (owner, 2026-12-24) | works, or is refused |
| bashy's own commands | ours | not affected |

For every tool of ours: an option is never ignored and never approximated. A
refusal exits non-zero, changes nothing, names the option, and gives the
supported bashy form where there is one. It never points to the system's tool:
bashy exists to behave the same on every machine, and a third-party tool
defeats that (owner, 2026-12-24).

A missing feature is p0 only when it blocks the work and there is no
workaround. Any other is a normal feature.

## Stories

1. **Nothing ignored, nothing approximated.** Go through the options of the
   built-in tools once. Each that is ignored or wrong is refused, or kept on a
   short list when it changes only the display (progress, colour). `--backup`
   keeps its plain form and refuses the rest. One table test covers the list.
2. **One refusal.** The shared option parser prints the message above for every
   tool; one test over all tools that a refusal changes no file.
3. **System tool first outside POSIX: dropped.** The owner said no on
   2026-12-24: a third-party tool defeats the consistency bashy is for.
4. **Close the backlog.** Each open "tool refuses option" todo is closed as
   solved by 2, raised to p0 if it blocks work with no workaround, or stays as a normal feature.
   The same pass lists tools that are not common and not worth keeping right, as
   candidates to demote to `examples/`. git, tar and jq stay. The list goes to
   the owner; nothing moves before the OK.

Order: 1, 2, 4.

## Not in scope

New options. A rewrite of any tool. Running the system's tool in place of ours.
The unpushed complete `cp --backup` work: it stays out. A release. Git's own
tests are Sprint 980, which stays as planned.

## Checks

The POSIX utilities' tests and the sealed Bash gate stay green by test name;
the 11 git file-loss cases stay safe; Mac, Linux and Windows each run the two
table tests. Rollback: each story is one commit per module and can be reverted.

## Prior art

GNU and BSD tools exit non-zero on an unknown
option before doing any work; we follow that.
