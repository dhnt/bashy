# Plan: bashy as an empty shell, every other tool added when needed

Owner request, 2026-12-25. Follows Sprint 987 and builds on the decisions of
Sprints 677, 692 and 749. Planning only: nothing here is built yet. Measured again on 2026-12-26, see "Ready to build".

## The idea

bashy is one tool: an empty shell, "the rod, not the fish". It has Bash, Bash#,
the POSIX tools that certification needs, and the few commands that find, add
and remove everything else. All other tools live outside, in `dhnt/optional`,
and arrive when they are first used. The ladder below (1, 2, 4, 8, 16, 32 and
the rest) decides which tools are offered first.

**The principle (owner, 2026-12-25): every command is always available by name.
The levels differ only in packaging, caching and loading.** No command is removed,
and a caller never needs to know which level a command is in. What a level may
change is the wait on first use, and whether the command is in the short default
list or found by search.

## What agents really use

Counted from past assistant sessions on the owner's two machines, 2026-11-22 to
2026-12-25: 111,781 shell calls, one count per tool per call. POSIX tools and
shell builtins are left out. Aliases of one job are counted as one family.

Limits: these agents were building bashy, so `go`, the work board and the
workspaces count higher than they would for a founder. Only the 400 most used
names per machine and assistant were kept, so "not seen" means never or almost
never typed. Use through a page or MCP is not counted. bashy's own run log was
used only as a cross-check, because test runs inflate it.

| Family | Uses | Share |
|---|---|---|
| git | 26,227 | 25.2% |
| work board (`sprint`, `todo`) | 15,347 | 14.7% |
| go | 10,661 | 10.2% |
| python | 10,024 | 9.6% |
| workspaces (`weave`, `claim`) | 8,301 | 8.0% |
| ssh | 5,438 | 5.2% |
| small GNU tools (`seq`, `mktemp`, `base64`, `tar`, ...) | 5,199 | 5.0% |
| messages (`mb`, `inbox`, `bus`, `notify`) | 4,617 | 4.4% |
| outpost | 4,139 | 4.0% |
| agents (`agent`, `chat`, `delegate`, ...) | 2,160 | 2.1% |
| everything else, 25 families | 12,102 | 11.6% |

Of the 121 verbs bashy adds, about 48 were not seen and 24 more were typed fewer
than 20 times. Of the 67 external tools, 52 were not seen.

Outside evidence points the same way: in the University of Washington's TraceLab
data (423,280 shell calls by Claude and Codex) the top names are `echo`, `grep`,
`sed`, `head`, `tail` and python; all but python are builtin or POSIX.

## The ladder

Language toolchains (go, python, node, perl) are left out of the percentages:
they are always downloads. Each step includes the ones before it.

| Step | Added | Share of uses covered |
|---|---|---|
| 0 | the shell, POSIX tools, and the rod: find, get, check, remove a tool | |
| 1 | git | 32% |
| 2 | the work board | 50% |
| 4 | workspaces · messages | 66% |
| 8 | small GNU tools · outpost with ssh · agents · secrets and accounts | 87% |
| 16 | curl · jq · process tools · kb and skills · browser · app shaping · approve and ask · dag | 95% |
| 32 | gh · rg · go · python · node · perl · desk pages · managers · meet and feed · update · cloud CLIs · containers · media · telemetry · code search · database | nearly all |
| 64, 128 | single tools that were not seen in use | |

The step is a rank, not a new command or a new field that a person must learn.

## Three levels (owner, 2026-12-25: agreed)

| Level | What | How it arrives |
|---|---|---|
| **Built in** | the shell, Bash#, the POSIX tools and the rod | in the program; small, rarely changes |
| **Included** | steps 1 to 16, plus go, gh and rg: 19 families, roughly 60 commands | installed by default at a fixed version, tested in every release, each one removable |
| **On demand** | everything else | fetched by name on first use, from `dhnt/optional` |

Apart from git, go, gh, rg, curl, jq and the small GNU tools, the included set is
the feature commands of yoke: work board, workspaces, messages, agents, outpost,
secrets, kb, browser, app shaping, approve and ask, dag. A yoke verb is not
included only because it is in yoke: the 48 that were not seen in use are on
demand, unless a rule below brings them in.

A tool is included when at least one rule holds:

1. **bashy needs it** to get, build, shape or repair itself: git, go, gh, curl.
2. **It is used a lot**: steps 1 to 16, and rg, the name Codex typed most here
   (a small sample, 277 calls).
3. **A person needs it to stay in control**: approve and ask, secrets, app shaping.

- **Cap: 20 families.** At the cap, adding one means taking one out.
- **go** is included but downloaded the first time something is built, because its
  SDK is about 500 MB unpacked (Sprint 677). The offline set carries it.
- **python** is on demand, the first in line, although it is fourth in use: new
  code is Go, and another language runs only inside a Bash# block.

**A second opinion.** An agent that worked on the owner's second machine gave its
own list from 72 sessions and 12,407 shell calls. It agrees on the start: git,
then the work board. For four it adds secrets and curl; for eight jq, `claim`,
messages and ssh. All of these are in the included set. It never needed the media
and club commands, names messaging and "who runs" as the most confusing overlaps,
and says complete git and jq matter more than the number of verbs.

## Where the weight is

rc.61 on macOS is 264 MB. Starting it takes 60 to 90 ms and 137 MB of memory;
the plain `bash` build is 16 MB, 4 ms and 11 MB. The heaviest parts are among the
least used:

| Part | Cost | Typed |
|---|---|---|
| embedded Ollama runner | 25 MB | `ollama` 7 times |
| symbol table, macOS | 16 MB, measured 2026-12-26 | |
| Kubernetes library, for `dks use` and `dks list` | 29 MB, measured 2026-12-26 | not seen |
| file browser | 16 MB, of which Swagger pages 9 MB, measured 2026-12-26 | a page, not counted |
| search and storage engines, for `db` | 119 packages | not seen |

The `optional/` folder itself is only about 0.4 MB inside the program. **Moving
the folder makes the repository cleaner; it does not make the program smaller.**
The program shrinks only when linked code leaves it.

## Rules that keep it from becoming a patchwork again

1. **The rod is part of the empty shell.** Finding, downloading and verifying a
   tool must work with nothing else installed. Sprint 749 left the downloader
   out of the core; this plan puts it back.
2. **Ready-built first.** A tool arrives as a signed, pinned, ready-built file.
   Building from source is for people who shape it. Today first use compiles,
   which took 14 to 18 seconds and needs a Go toolchain (todos `8635d6757a7c`,
   `4f8f81c2ad8c`).
3. **Every tool stays findable by name**, also when it is not installed, and an
   unavailable tool says how to get it. bashy never hands over to the system's
   tool of the same name.
4. **Offline uses what exists** (Sprint 654): `bashy self bootstrap` captures what
   an air-gapped machine needs, `self export` and `self import` carry it as one
   file, `self seal` turns the network off. No second offline format is made.
   It already takes the Go toolchain, the tools in the download cache and the
   modules of `optional/`. Two things must follow this plan: it takes only tools
   that were downloaded before, so the profile must name the wanted set; and it
   reads `optional/` from the bashy checkout, so it must read the pinned
   `dhnt/optional` after the move.
5. **One job, one tool.** Overlapping verbs are merged before they are moved.
   Moving a duplicate only hides it.
6. **One repository for optional tools**, laid out like `dhnt/examples`: tools in
   `dhnt/optional`, apps and samples in `dhnt/examples`.
7. The certified shell, POSIX tools and Bash# are not touched.

## Overlaps to decide on

A first list, for the owner to choose from. No name changes without that choice,
and old names keep working.

| Job | Names today |
|---|---|
| messages | `mb`, `inbox`, `bus`, `notify`, `feed`, `meet`, `chat` |
| who leads work | `steward`, `conductor`, `foreman`, `supervise`, `supervisor`, `director`, `autopilot`, `delegate`, `coach` |
| people and groups | `team`, `group`, `circle`, `member`, `person`, `peer`, `contacts`, `directory`, `whois`, `profile` |
| lists of the same thing | `agent`/`agents`, `skill`/`skills`, `secret`/`secrets`/`vault`, `tool`/`tools`, `model`/`models`, `resource`/`resources` |

## Prior art

- **Inside bashy:** adapters built on first use, `binmgr` (download, verify,
  run), shape slots, `dhnt/examples` with a pinned commit (Sprint 987). Reused.
- **Outside:** mise installs a tool on first use when it is marked lazy, needs to
  be told command names it does not know, and has an option to install everything
  ahead for images. Its aqua registry checks checksums, signatures and provenance
  only where the recipe declares them. The idea is taken; no code.
- **Pitfalls:** a checksum from the same place as the file proves nothing; a tool
  that is missing must not silently become the system's; macOS refuses a changed
  signed file. The story on ready-built tools records the full look first.

## Ready to build (measured 2026-12-26)

Measured on macOS arm64 at bashy `8a64e4dd`, the branch of Sprint 987, in a
scratch copy. Linux and Windows sizes are measured by the builder.

**Story 1 takes the program from 264 MB to about 183 MB.**

| Cut | Saves | Why it is safe |
|---|---|---|
| Ollama runner | about 27 MB | the released program has no Ollama engine: `bashy ollama` only prints help or refuses. The engines build keeps it |
| Kubernetes library | 29 MB | one file uses it, `internal/agentos/dks_scope.go`; `bashy kubectl` can make the same calls |
| symbol table, not on Linux | 16 MB | the stripped macOS build passes `elfaudit --bashy-signal` and `releaseeligibility` |
| Swagger pages | 9 MB | the API description they show is not linked into bashy |

Under 60 MB therefore depends on story 4.

**Start time is mostly not size.** With all four cuts it went only from 67 to
60 ms, where an empty program measures 12 ms the same way. About 16 ms is the
setup of linked libraries (most: `modernc.org/libc` 2.2 ms, bleve 1.2 ms,
excelize 1.0 ms) and about 13 ms depends on the bashy home folder. The limit in
story 7 is stated as time above an empty program on the same machine.

**Story 2 needs two shapes, not one file per tool.**

- **Small tools:** 63 of the 112 folders in `optional/` are small tools compiled
  in. In one file, chosen by name, they take 64 MB; without `watch`, `tree`,
  `tar`, `why`, `atq`, `atrm` and `stat`, the other 56 take **6.3 MB**. Those
  seven pull in large libraries, which is fixed first.
  *Changed on 2026-12-26:* 61 of the 63 are already linked into bashy, and scripts
  use that copy. Only the front door (`bashy seq`) compiles a second one. For now
  the front door runs bashy's own copy: no new file, no download. The combined
  file is needed when the tools leave the program, in story 6.
- **Tools bashy downloads** (`gh`, `kubectl` and others): today each gets its own
  wrapper program, 56 MB for `gh`, only to run the downloader that bashy already
  contains. bashy calls its downloader directly and the wrapper goes away.
- **Trust:** the SHA-256 of every file for every system is committed in bashy's
  source and so covered by bashy's own signature. `binmgr` has this already
  (`pins.go`, `RequireCommittedPin`). No signature tool is needed at first use.

Prior art for story 2: mise with the aqua registry verifies only what each recipe
declares, so here a missing hash is a refusal, not a warning. u-root's gobusybox
packs many Go commands in one file; the idea is taken, no code, because the tools
here already share one entry point. The Update Framework's list of attacks was
checked: a committed hash and version stop a changed, wrong, mixed or rolled-back
file; the download needs a size limit against an endless one; being held back on
an old version is the job of bashy's own update.

**Story 5: hide, do not merge.** Calls that named each verb, on one machine since
2026-11-22, 19,759 shell calls in all:

| Job | Used | Hardly or never used |
|---|---|---|
| messages | `mb` 2043, `chat` 445, `inbox` 302, `meet` 43 | `feed` 2, `bus` 0, `notify` 0 |
| who leads work | `delegate` 24, `steward` 18, `conductor` 10, `supervisor` 9 | `foreman` 4, `supervise` 1, `coach` 1, `director` 0, `autopilot` 0 |
| people and groups | `team` 68 | `person` 6, `directory` 6, `whois` 4, `profile` 4, `member` 3, `group` 2, `contacts` 2, `peer` 0, `circle` 0 |

Of the singular and plural pairs, `agent`, `skill`, `secret`, `tool`, `model` and
`resource` already share one command; the plural is a hidden alias. The verbs in
the first column do different jobs. **Recommendation: merge nothing; leave the
last column out of the default list.** They still run by name and are found by
search. This removes the clutter without changing any behavior.


## Stories, in order

1. **Cut dead weight**: the unused Ollama runner, the symbol table on macOS and
   Windows (Linux needs it), the Swagger pages, the Kubernetes library.
2. **The rod**: ready-built, signed tools on first use, kept in the existing download
   cache so that `bashy self bootstrap` carries them to air-gapped machines.
3. **`dhnt/optional`**: the public repository (owner's yes, 2026-12-25), and the move of `optional/`. The tools
   that were not seen in use go first.
4. **Heavy parts leave the program**: database, Kubernetes, file browser, browser
   control and ycode become separate tools.
5. **Clear the clutter from view**: the default list and help show the included
   set; everything else is found by search and runs by name. Then one proposal
   for the overlapping verbs above, where two names do one job: the owner chooses
   which share one implementation, and every old name keeps working.
6. **Included set**: the empty shell is what is built; the included tools are
   installed beside it by default.
7. **Size and startup limit** in the release check, so it cannot grow back.

Stories 1 and 7 can start as soon as Sprint 987 is done. Stories 3, 4 and 6 wait
for story 2. Story 5 waits for the owner.

## Targets, checks and the way back

- Target: the empty shell under 60 MB and under 15 ms. Sprint 677 measured a
  similar core at 45 MB; to be measured again.
- Every name that runs today still runs on a clean macOS, Linux and Windows
  machine, compared by name, and once with no network and the offline set.
- The Bash 5.3 gate and the startup test stay green; no test is dropped to pass.
- Repositories: bashy, yoke, `dhnt/optional`, the pins here. Builders and budget
  are set when the sprint is started; not more than two builders at once.
- Main risk: a tool that is missing when an agent needs it. That is why story 2
  comes before any tool leaves. Each move is one commit that can be reverted.

## Order for the next release (2026-12-26)

The owner wants Sprints 987 and 990 in the next release. One builder, in this order:

1. S990.1, when Sprint 987 has landed.
2. S990.2, parts 1 to 4 in order.
3. S990.5 part (1), the short default list; it can fill a wait.
4. S990.3.
5. S990.7, with the limit set from what was reached.

**Later, not in this tag:** S990.4, and S990.6, which needs it. The limit of 60 MB
stays the goal for them. This, and merging no verbs in S990.5, is the working
assumption of the supervisor until the owner answers. Neither story is started.

The outpost fix `766bfbc73b76` is separate. After any of these steps the program is whole and
can be released: if time runs out, the release is cut there and the rest waits.

## Release notes, draft

One line per story, corrected by its builder when the story is accepted. A line
is used only if its story is in the release.

- **S990.1** bashy is about 80 MB smaller on macOS (corrected per system). Every
  command still works. `bashy runner` is only in the engines build. The API
  description page inside the file browser is gone.
- **S990.2** Almost no tool needs a Go toolchain any more; `govulncheck` still does.
  98 optional tools now start from bashy itself, with nothing to build. A tool that is
  downloaded on first use must match bashy's own list, or it is refused.
- **S990.3** The source of those 98 tools now lives in `dhnt/optional`. Call them by the
  same name as before. For a machine with no network, run `bashy self bootstrap` where
  there is one, then `bashy self export` and `bashy self import`.
- **S990.4** The database, Kubernetes, file browser, browser control and ycode are
  fetched on first use, under the same names.
- **S990.5** The default list is shorter: 14 rarely used commands are left out of it.
  They still run by name, and search and `--all` still show them. No commands
  were merged or removed.
- **S990.6** A default install brings 19 tool families, each removable.
- **S990.7** A release is refused when bashy grows or starts slower than its limit.
- **Fix** `bashy outpost ssh exec` sends piped input. A script that loops over its
  own input needs `-n`, as with ssh.

## What a real empty shell measures (2026-12-26, after the tag was frozen)

macOS arm64, release flags, at bashy `b49c7dba022f`. Trial programs, built from parts and thrown away.

| Program holds | Size | Start |
|---|---|---|
| shell and POSIX tools | 30 MB | 7 ms |
| the same, with the downloader and the list of downloadable tools (the rod) | **46 MB** | **10 ms** |
| the same, with yoke's other small commands | 107 MB | 26 ms |
| the same, with teams, messages, sprints and the pages | 121 MB | 28 ms |
| bashy today (after the grammar cut: 173 MB) | 183 MB | 33 ms |

- **S990.4 as listed cannot reach 60 MB.** Its five parts are about 16 MB together. Done instead: unused language
  grammars, 10 MB, and the file browser's web pages, 7.5 MB, fetched on the first open. bashy is 165.5 MB with both.
- **`db` stays.** Its start cost is about 7 ms in two outside libraries (`modernc.org/libc` netdb, bleve scorch). Making
  them load late needs two more forks to maintain; not worth it now.
- **The target of 60 MB and 15 ms is reachable only by S990.6**, with two programs: the empty shell (row 2), and a
  companion that holds everything else and is installed beside it by default. The shell passes a name it does not hold to
  the companion.
- **The price.** A default install gets larger, about 46 MB more, because both programs hold the shell. Only a minimal
  install is small.
- **The hard part.** Hints, approvals, guards and records for agents live in `internal/agentos`, which is about half of
  the code, and work inside every `bashy -c` of an agent. The small shell must hand such a call to the companion; it may
  never run it without the guards. When the companion is missing, an agent's call is refused, with the command that
  installs it.
- **First step, if the owner says yes:** a trial that proves this hand-over and compares every name and every guard, old
  against new. Nothing ships from it.

## Not in this sprint

Removing any command, changing what a verb does without the owner's choice, a release, a
hosted deploy, or a new language or package format.
