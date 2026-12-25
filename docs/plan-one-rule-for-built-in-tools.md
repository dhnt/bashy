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
| Outside POSIX, also a system tool | **proposed, owner to decide:** the system's when installed, ours only where it is missing | ours: works, or is refused |
| bashy's own commands | ours | not affected |

For every tool of ours: an option is never ignored and never approximated. A
refusal exits non-zero, changes nothing, names the option, and gives the
command that works (the system tool by its full path where there is one).

## Stories

1. **Nothing ignored, nothing approximated.** Go through the options of the
   built-in tools once. Each that is ignored or wrong is refused, or kept on a
   short list when it changes only the display (progress, colour). `--backup`
   keeps its plain form and refuses the rest. One table test covers the list.
2. **One refusal.** The shared option parser prints the message above for every
   tool; one test over all tools that a refusal changes no file.
3. **System tool first outside POSIX.** Only after the owner's go. One switch,
   in the place where a name is resolved. It must keep: the certification
   route, hosts with no such tool (Windows, small containers), a way to ask for
   ours by name, and `type` naming the tool that really runs.
4. **Close the backlog.** Each open "tool refuses option" todo is closed as
   solved by 2 or 3, or stays as a normal feature the owner may plan.

Order: 1 and 2 first, 3 on the go, 4 last.

## Not in scope

New options. A rewrite of any tool. The unpushed complete `cp --backup` work:
it stays out. A release. Sprint 980 (git's own tests) waits for the decision on
story 3, because with the system's git first it matters only where there is none.

## Checks

The POSIX utilities' tests and the sealed Bash gate stay green by test name;
the 11 git file-loss cases stay safe; Mac, Linux and Windows each run the two
table tests. Rollback: each story is one commit per module and can be reverted.

## Prior art

BusyBox makes "own applet or system tool first" one build switch
(`FEATURE_PREFER_APPLETS`) for all applets instead of a choice per tool. We take
the idea of one switch, no code. GNU and BSD tools exit non-zero on an unknown
option before doing any work; we follow that. Known pitfall: running a tool
found through PATH can start a planted program or call back into bashy, so
story 3 looks up the full path and refuses to start itself, as the git door does.
