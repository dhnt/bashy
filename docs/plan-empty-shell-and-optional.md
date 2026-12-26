# Plan: bashy as an empty shell, every other tool added when needed

Owner request, 2026-12-25. Follows Sprint 987 and builds on the decisions of
Sprints 677, 692 and 749. Planning only: nothing here is built yet.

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
| symbol table, macOS | about 20 MB (Sprint 677) | |
| Kubernetes library, for `dks` | about 18 to 22 MB (Sprint 677), 248 packages | not seen |
| file browser with Swagger pages | 16 MB, 202 packages | a page, not counted |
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

## Not in this sprint

Removing any command, changing what a verb does without the owner's choice, a release, a
hosted deploy, or a new language or package format.
