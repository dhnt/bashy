# Plan: the yoke pack, new features without a new bashy

Sprint 1004, created 2026-12-29 at the owner's request. A plan only: nothing is
built yet, and nothing here goes into rc.64.

## Goal

bashy relates to yoke as bash relates to the commands it runs. Once bashy is
installed, a new or shaped yoke feature reaches the computer alone. bashy,
outpost and cloudbox are not rebuilt for it, so a yoke change cannot break the
three programs that keep a computer connected.

Owner's decisions, 2026-12-29:

- The core foundational parts stay in bashy.
- Yoke may be built as a whole; it need not be split per command.
- The yoke that stays built into bashy is the bare minimum.
- The first downloadable pack is empty, so that versions installed early can take
  later packs.
- A larger total download is fine: bashy is downloaded again only when bashy
  itself has a new version.

## Three layers

| Layer | Contents | Released |
|---|---|---|
| **Base** | bashy, outpost, cloudbox | rarely, tested together |
| **Yoke pack** | one program with the yoke commands | often, alone, tested against the current base |
| **Data and apps** | `dhnt/fleet`, `dhnt/examples` | any time, no build |

**What stays in bashy (the foundation).** A pack can never supply or replace it:

- the shell, Bash#, the POSIX tools, and git
- finding, downloading, checking and undoing tools, packs and catalogs
- the guards around every command: approvals, claims, the gateway cap, autopilot
  limits, audit, secrets and identity
- the way to outpost, remote access, `self`, upkeep and shape's own control

**The built-in yoke is the bare minimum.** A yoke command stays in bashy only if
one of these holds; everything else belongs to the pack:

1. a guard needs it: `approve`, `ask`, `claim`, `secret`, identity
2. it gets, checks, repairs or undoes a pack, a tool or bashy itself
3. it reaches or restores the computer: the way to outpost

So the fallback for a bad pack is the **previous pack**, kept on disk, and not a
second full yoke inside bashy. The installer brings a pack along, also in the
offline set, so a new computer has every command from the start.

A command leaves bashy only after it has run from the pack in one public release.
Until then its built-in copy stays, so nothing that works today stops working.

**It starts with an empty pack.** The first published pack holds a manifest and no
commands. The first bashy with pack support takes it, checks it and undoes it
through the real download path, and every command still runs from its built-in copy.
From then on that bashy can take any later pack that its interface number allows.
A bashy from before pack support needs one last normal upgrade.

What that first bashy reads can hardly be changed later, so it is kept small and
fixed by the contract: the manifest format, the interface number, the place of the
hashes, and the way a command is started. Unknown manifest fields are ignored; what
an old bashy must not ignore raises the interface number.

## What was measured (2026-12-29, macOS arm64)

| Fact | Value |
|---|---|
| Commits since 2026-11-29 | shell engine and coreutils 122, yoke 1,145, bashy 2,025 (its yoke wiring, tests and docs included) |
| yoke packages bashy imports | 169; yoke imports none from bashy or outpost |
| Whole `yoke` program | 128 MB, built in 13 s with a partly warm cache |
| One command alone (`todo`, `mb`, `kb`) | about 100 MB each: they share most of their code, so one pack, not one file per command |
| Wiring in `bashy/internal/agentos` | 382 files, about 107,000 lines without tests; the guards are part of it |
| yoke packages outpost compiles in | 20, at its own pin; a new pack does not change them |

## What exists and is reused

| Need | Already there |
|---|---|
| Take an exact version, check it, switch in one step, undo | `bashy fleet update` (yoke `pkg/fleet/catalog_update.go`, Sprint 998) |
| Send a command to another program, with the record and the guards kept | `runCommandAdapter` and the shape slots (`internal/agentos`) |
| Commands that already stand alone | `bashy/yoke/*`; `mb` and `inbox` are packages with a 12-line program in front |
| One program holding all yoke tools | `yoke/cmd/yoke` |
| Build, sign and check release files | `bashy/tools/release` |

Sprint 990 left out a two-program install (S990.6). It was judged on size. The
reason here is another one: updates without touching the base. Its warning
stands: an agent's command may never run without the guards.

## Prior art

- **Terraform, go-plugin, Docker** check an integer interface number that is
  separate from the release version and changes only on a break. Taken.
- **kubectl and gh extensions** have no such check, so a mismatch shows up in the
  middle of a run, and two plugins with one name are settled by search order
  without a warning. Not copied: here a clash is refused.
- Source for both: a design survey, github.com/dynamous-business/local-agent-crew-archon
  issue 197, read 2026-12-29. It is second-hand; story 1 checks it against the
  official documents. No code is taken.
- **Pitfalls:** a checksum from the same place as the file proves nothing; an old
  version offered as new; a name that hides a trusted command; a half-written
  install; new and old programs writing one file.

## Rules

1. **Order:** an active shape slot, then the active pack, then the previous pack,
   then the built-in copy where one still exists. A pack older than the one that
   came with bashy is not used, and `status` says so.
2. **Interface number.** The pack names the lowest bashy interface it needs. If
   bashy is older, the pack is refused before the switch, naming the fix.
3. **Names.** The pack lists its commands. A name from the foundation is refused.
   A new name works at once, with help and in the command list.
4. **Guards.** bashy applies them before it starts the pack. When the pack runs a
   shell command, it asks the bashy that started it; it never uses an engine of
   its own. A command that cannot do this yet stays built in.
5. **The base does not need the pack.** Connecting, remote access, update, undo
   and the guards work with no pack, or a broken one.
6. **Shared files.** Within one interface number, formats in `~/.bashy` only gain
   fields, and a writer keeps fields it does not know. Anything else raises the
   number.
7. **Trust.** The hashes of a pack are published in a small versioned Go module
   and read with the checked download the fleet catalog uses, not from beside the
   file. An exact version only, never a branch.
8. **No failure is silent.** A command that falls back says so once, on stderr.
   A command found only in a missing pack fails with the command that gets it.

## Stories

### 1. bashy runs a yoke pack
`bashy yoke status`, `bashy yoke update VERSION`, `bashy yoke update --undo`, and
the choice of program by the rules above. Story 1 also writes the list of built-in
commands, each with its reason (1, 2 or 3), and a test that fails when the list
grows without one. The pack here is a local file or a
stand-in source; nothing is published. Extends the fleet updater, no second one.
First the contract: a new `shapeware/yoke-pack/CONTRACT.md` with one assertion
per rule, then the code.

Done when its judge and the agent-identity judge pass, and a damaged, too new,
too old, name-stealing and half-written pack each leave the old one working.

### 2. Messages move first
`mb` and `inbox`, with their packages, move from `bashy/yoke` to the yoke
repository. bashy's built-in copy imports the same code, so there is one source
instead of today's copies. They run from the pack.

Done when output, exit status and records are the same before and after, called
by a person, a dispatched agent and a script; and when a changed `mb` reaches an
installed bashy whose SHA-256 did not change.

### 3. Old and new side by side
Tests with the first bashy that takes packs, the last released one, and a newer pack on one `~/.bashy`: both write
messages at the same time, each reads the other's, undo loses nothing. A second
test runs the pack against the released outpost and a stand-in for the hosted
service, using the public wire contract only.

Done when both run in the pack's own release check and fail on a planted break.

### 4. The pack has its own release, first with an empty pack
Done second, right after story 1. The first release is the empty pack.

A version tag in the yoke repository builds, signs and checks the pack for the
five released systems, using `tools/release`, and publishes the hashes as in
rule 7. A size limit per system is included. The installer and the offline set bring
the pack along.

Done when the empty pack is taken and undone on fresh Mac, Linux and Windows
machines, with the hashes of bashy and outpost compared before and after.
Publishing needs the owner's yes. The bashy
that first took the empty pack is kept as a fixture: every later pack is tested
against it.

### 5. Shaping yoke makes a pack, not a bashy
A shaped yoke command is built into a local pack and made active through the
same switch, with the same undo. A shape that touches the foundation is told that
it needs a new bashy.

Done when an agent changes `mb` by shaping, uses it, and undoes it, with no build
of bashy; and the shape judge passes.

## Order, people, budget

1, 4, 2, 3, 5: first the way to take a pack, then the empty pack, then the first
commands. The numbers are kept because the stories carry them. One builder at a time. The reviewer uses another model.
The manager and the builders are named when the sprint starts.

**Release (owner, 2026-12-29): v1.0.0-rc.65** is the first bashy that takes packs.
It needs stories 1 and 4, with the empty pack. Stories 2, 3 and 5 come after it
as packs where they can, or in a later bashy where they change bashy itself.

**Start:** after rc.64 is out, on fresh heads. Story 1 reads the front door that
rc.64 is freezing now.

**Repositories:** yoke, bashy, the pins here and in ycode. No change in outpost or
cloudbox is expected; if one turns out to be needed, stop and ask.

**Tests:** each story runs its own judge and the unit tests of what it touched.
The Bash 5.3 gate and the start time run once, on the finished candidate. macOS
on the dev box, Linux on the gate host, Windows on the Windows host.

## Risks and the way back

| Risk | Answer |
|---|---|
| A command runs without the guards | rule 4, one assertion per guard; not proven means it stays built in |
| Slower commands, since a second program starts | measured in story 1 against today's adapter; reported before story 2 is accepted |
| Old and new write one file differently | rule 6 and story 3 |
| The pack becomes a second way to break a computer | rule 5 and undo |

Way back: undo to the previous pack. While the built-in copies exist, removing the
pack also works. Every move is one commit
that can be reverted.

## Not in this sprint

- The other command groups. Next, by how often they change: the work board, Today,
  shaping. Each gets a story after story 3 has shown the way.
- Taking commands out of bashy. `mb` and `inbox` are the first to leave, after one
  public release in which they ran from the pack; then each group in turn, until
  only the bare minimum is left.
- A separate version for outpost: it stays in the tested base.
- One download per command, automatic pack updates, and any hosted deploy.
