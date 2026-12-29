# Plan: bashy fits a small computer and looks after itself

Owner request, 2026-12-27. Shelved the same day by the owner until the features
for v1.0.0 are complete; not started. Stories 1 (the leak in Today) and 10 (the
File Browser) moved to Sprint 993; on 2026-12-28 story 1 went on to Sprint 996
and story 10 to the backlog.

- "bashy must be able to run with disk 100gb preferably"; smooth with 16 GB of
  memory and a 500 GB disk for the average work of a regular user.
- Self monitoring, healing and cleaning are built in, and the monitoring
  reminds the sprint manager whose work caused the growth.
- The disk difference before and after a sprint triggers the clean-up. It is a
  required step for the sprint manager and the supervisor.

## What we measured

A development Mac with a 2 TB disk, 1.4 TB used, 2026-12-27. Sizes are what
the folders report; the system shares some blocks, so they add up to more than
the disk really uses.

| Size | What | Who gets it |
|---|---|---|
| 504 GB | Go's build cache, which has no size limit | people who build Go code, bashy's own work most of all |
| 254 GB | temp folders of tests and builds that were stopped before they cleaned up | bashy developers |
| 157 GB | sprint handoff folders: builds, seals, proofs | bashy developers |
| 112 GB | leftovers in Today's data folder | **every user** |
| 47 GB | the shared temp folder | bashy developers |
| 12 GB | downloaded tools | every user, less with fewer tools |
| 10 GB | workspaces | people who run sprints |

Also 118,000 empty pipe files left in the temp folder by the shell.

Memory right after a restart: about 2 GB for bashy's own services (page server,
meet, outpost, browser control twice, telemetry store, MCP), before any agent.

## Causes found

1. **Today builds a program at each refresh.** The feed runs the `apps` script,
   a Go block. bash `polyglot/go.go` RunProgram compiles it every time and keeps
   nothing. When the refresh is stopped, Go's work folder stays in
   `BASHY_HOME/shape/today/.../data`, because that folder is the script's TMPDIR
   (yoke `pkg/shape/contain`). 10,213 folders of 11 MB in five days.
2. **The clean-up never ran.** bashy has an hourly temp clean-up, but only while
   a steward seat is held (`bashy resource temp`: "has not run yet"). It knows
   six folder names, waits a day, and does not look at the build cache.
3. **Nobody owns a leftover.** No record says which sprint made a folder.

## What exists already

- `bashy resource system | watch | pressure`: live numbers, thresholds, alarms.
- the stats panel on Today; `bashy otel` with a local store for history;
- the temp clean-up of `internal/agentos/temp_prune.go`;
- `bashy sprint prune` and the planned `sprint check` (todo e4d4bc4ddf8e).

What is missing: nothing starts them by default, nothing acts, nobody is told.

## Prior art

Ideas only, no code taken. Docker and Bazel cap a build cache by size and drop
the least recently used part. systemd-tmpfiles cleans temp folders by age and
journald caps its own logs by size and by free space. Go removes cache entries
unused for about five days and has no size cap. Monitors such as netdata watch
and alert but do not know which piece of work caused the growth; that link is
ours to add. Pitfalls: a cleaner that follows links or guesses by name can
delete a person's files, so bashy removes only what it made itself, never
follows a link out of its folders, and never touches a folder in use.

## Targets

For a regular user (Today open, one or two assistants, a few apps), proposed:

- all of bashy's own data and tools at most 10 GB, checked by a test;
- at most 1 GB of memory for bashy's services when idle;
- works on a 100 GB disk: at 10 GB free it cleans, at 5 GB free it starts no
  new heavy work and says why.

## Stories, in order

1. **Stop the leak in Today.** Compile a Go block once and reuse it while its
   source, module files and Go version are the same. Its work folder lives in
   bashy's own temp folder and goes when the run ends, also after a stop.
   Proof: 200 refreshes, half of them stopped, leave no new folder and compile
   once.
2. **One temp folder per piece of work.** What bashy starts gets its temp folder
   under one root, named by sprint and session, so every leftover has an owner.
   It is removed when the work ends. Pipe files included.
3. **Health check in the outpost.** Once a minute: processor, memory, disk,
   network, and the size of bashy's own folders. It uses the existing resource
   code, runs without a steward, and keeps its history in the telemetry store,
   with a small file as the fallback when the store is off.
4. **It cleans by itself.** Own leftovers first, then caches down to a size
   limit, oldest first. Shorter waits when the disk is low. It shows what it
   removed. Work that exists nowhere else is never removed.
5. **It reminds the one who caused it.** Growth is booked on the sprint by its
   temp root, workspaces and handoff folder. Over its allowance, the manager gets
   a message with the size, the folders and the command that cleans them; the
   supervisor is told when it is not done in time.
6. **Required step at start and close.** `sprint start` records free space and
   the size of what the sprint owns; `sprint end` compares and refuses while the
   sprint's own growth is neither cleaned nor kept with an owner, a reason and an
   end date. Part of e4d4bc4ddf8e. The refusal counts only what this sprint
   owns, because other work changes free space too.
7. **Less memory when idle.** Services start on first use and stop when idle;
   the telemetry store and the browser helper first.
8. **Prove it on a small computer.** A machine with 16 GB of memory and a 100 GB
   disk runs a normal day by script: sizes and memory stay within the targets.
9. **Feed auto evolve** (owner, same day). Cleaning treats the symptom. When the
   same kind of growth comes back, the health check hands it to the auto-evolve
   loop as a finding: what grew, how much, which command made it. The loop
   proposes the fix at the source as a todo, under its usual approval rules. This
   is the existing item b1674700ed77 (resource and cost trends); no second loop.

## Where bashy may read and write (owner rule, 2026-12-27)

"bashy should for its own operations [be] restricted to ~/.bashy/ and /tmp, for
others only as the apps require it."

- **bashy itself** (services, caches, logs, indexes, telemetry, downloads, health
  check, clean-up) uses `~/.bashy` (`BASHY_HOME`) and one private folder under
  `/tmp`, open to its user only, because `/tmp` is shared.
- **An app or a command** reaches further only for the folder it needs: the
  repository a person works in, a file they name, a folder they share. The app
  declares it, and the grant covers that folder and no more.
- **Kept outside, each for a reason:** the programs in `~/.local/bin`, the
  start-at-login entry the system requires, and the settings files of other
  tools (git, ssh, the vendor assistants) when bashy is asked to connect them.

Two settings name the two places (owner: "define BASHY_BASE and BASHY_TEMP", "or
similar"). `BASHY_HOME` already is the base and is used in about 1,000 files, so
it keeps its name and no second name is added.

| Setting | Default | Holds |
|---|---|---|
| `BASHY_HOME` | `~/.bashy` | all that must last: data, settings, logs, downloaded tools; caches under `cache/`, which can be deleted at any time |
| `BASHY_TEMP` | `/tmp/bashy-UID`; on Windows a `bashy` folder in the user's temp folder | work in progress, one folder per sprint and session |

- `BASHY_TEMP` is made with access for its user only. bashy refuses it when it is
  a link or belongs to someone else, because anyone can create names in `/tmp`.
- Nothing that must last goes there: the system may empty it at any time.
- What bashy starts gets its own folder below it as `TMPDIR` (`TEMP` and `TMP` on
  Windows), so other tools' leftovers land there too and are removed with it.
- The many settings for single folders (`BASHY_ROOM_DIR`, `BASHY_BIN_CACHE` and
  others) keep working; their defaults come from these two.
- `bashy doctor` shows both places, their sizes, and any other place in use.

Measured on the development Mac, bashy also writes to `~/.cache/bashy` (7.6 GB),
`~/Library/Caches/bashy` (12 GB), `~/.cache/outpost` (4.1 GB in the file index),
`~/.config/bashy`, `~/.local/share/bashy`, `~/.agents/otel` and
`~/Library/Application Support`. About 140 places in the code choose such a
path. One root also makes the size limit, the clean-up and removal simple.

## Private folders on macOS (owner's yes, 2026-12-27)

bashy runs without a person present, so it must not open the folders macOS
guards with a permission question, unless the user asks for one of them.

**Cause found.** The macOS permission log of 2026-12-27 names `outpost start`
itself, two and a half minutes after it started. Its built-in File Browser
(`cmd/outpost/capability_files.go`) has the whole home folder as its default
scope and scans it for a search index after each start: Desktop, Downloads and
other apps' data included. The index file on that machine is 4.3 GB. The engine
has a rule to show a folder without indexing it (`Viewable`); it is not used.

10. **The File Browser stops scanning the home folder.** Guarded folders are
    shown, not indexed, and are opened only when the user opens them. The index
    gets a size limit, and the old index file is replaced.
11. **One list of private folders for all of bashy.** Desktop, Documents,
    Downloads, Pictures, Movies, Music, iCloud and other drives, and other apps'
    data. Background services, scans, search, health checks and clean-up skip
    them. It extends the list ycode has (`internal/runtime/fileops/protected.go`).
    Naming a path there, or sharing it, is the user's request; an agent looking
    around is not. The browser extension's developer option moves out of
    Downloads into bashy's own folder.
12. **A headless run never waits for a click.** It refuses at once, names the
    folder and says how to allow it; the request can go through Today or the
    phone. macOS may still want one click on the computer itself.
13. **Release test on macOS.** Start outpost, let it idle past its first scan and
    run the usual background work; any request for a guarded folder in the
    permission log fails the test.
14. **Everything of bashy's own under one root.** One function gives the path for
    data, cache, logs and temp; the places that choose their own path use it. New
    installs start there. On an existing computer the old folders are moved once,
    when the services restart: caches are dropped and built again, data is moved
    and checked before the old copy goes. A test runs the services and fails on
    any write outside the allowed places. This touches several repositories, so
    it lands module by module after stories 1 and 10, not in one change.

Signing with an Apple Developer ID would keep one "Allow" across updates. The
owner said not yet (2026-12-27): no story, and no release depends on it.

## Not in this sprint

Moving more tools out of the program (docs/plan-empty-shell-and-optional.md).

## Risks

Deleting too much is worse than keeping too much: every removal has a test for
the case where it must refuse. A compiled block is reused only when all of its
inputs are the same, or a stale program could run.
