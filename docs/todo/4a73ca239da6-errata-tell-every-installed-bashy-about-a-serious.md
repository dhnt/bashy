---
id: 4a73ca239da6
kind: feature
title: 'Errata: tell every installed bashy about a serious known bug, and stop the harmful command until it is fixed'
seq: 1798146008
status: wontfix
priority: p1
labels:
    - security
    - release
created: 2026-12-25T00:49:22.836522Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
closed: 2026-12-26T21:08:39.185483Z
---

Owner wish, 2026-12-24: "bashy should support some mechanism for p0 such as security/serious bugs similar to erratum publication."

## Why

rc.60 `git reset --hard` deletes untracked and ignored files, and `git rm` deletes modified files; both exit 0 (yoke todo 1cde30297c94). We knew, and had no way to tell installed copies:
- self-heal and hints react to a failure; this reports success;
- shipped kb pages are read at the installed release's commit, so a new page does not reach it;
- the daily update check only says that a newer release exists.

## What exists in bashy (reuse, do not repeat)

- `bashy/internal/agentos/self_update.go`: daily detached check, state file, one stderr line, never blocks a command, off switch.
- `bashy self heal check`: one row per item with the next command.
- `bashy/SECURITY.md`: private reports, GitHub security advisories.
- ed25519 signing already used for directory entries.

## Prior art

- OSV schema (id, modified, withdrawn, affected ranges, database_specific): the common advisory format. Go serves its vulnerability data as static JSON files. Take the format and the static file.
- The Update Framework (TUF): signed metadata with a version that only goes up and an expiry, against rollback and freeze. Take those rules, not the framework.
- Not checked yet: licences of any library used, the current text of both specs, how Homebrew, npm and Linux distributions word and withdraw notices.

## Smallest version (proposal)

1. Errata are an index, not a second record (owner, 2026-12-24: "the errata could just be the index to the p0 in the sprint. and dhnt.io is just the real time notification of it the installed bashy instances"). The p0 story is the source of truth: what happens, the cause, the fix, its status. `errata.json` is generated from the p0 stories labelled `errata`; nobody edits it by hand.
   - Index entry: story id and link, title, affected versions, the command and flags to stop, the safe bashy alternative if there is one, the fixed release. The story carries these as a few frontmatter fields; field names follow OSV where one fits.
   - The label is the publish step. Most p0s only mean "interrupt current work" and stay out of the index; a security p0 is labelled when it may be public.
   - Accepting the story and releasing the fix fills in the fixed release, which is what starts the healing. Removing the label withdraws the entry.
   - dhnt.io is the notification channel: it carries the signed index to installed copies at `https://dhnt.io/errata.json`, in real time to an outpost that is connected, by the periodic check to the rest. `https://dhnt.io/errata` is the same index as a page, linking to the stories. Publishing must not wait for a hosted release train.
2. Startup check, heal first (owner, 2026-12-24: "a fixed uri so bashy will start by checking it and auto heal first"). Every bashy start reads one local file, `$BASHY_HOME/errata.json`, before it runs anything. bashy itself never waits for the network, not even on the first start.
   - Who fetches: the outpost, when it runs. A connected one is told at once that the index changed and fetches it; every running one also checks the fixed address periodically (proposed: hourly, random spread, conditional request) and replaces the local copy atomically. A notification only says "fetch now"; it carries no content to act on.
   - No outpost running: bashy's existing detached update check does the same fetch when the copy is stale. The installer places the first copy.
   - Both use one shared fetch-and-verify function. bashy verifies the signature again when the file changes, so a local copy is not trusted because of where it lies.
   - The repo copy is the fallback address. No user data is sent: the whole list is downloaded and matched locally.
3. Auto-heal: when a data-loss or security entry affects this version and names a fixed release, bashy installs that release through the existing `self update` apply path (verified archive, staged for the next start, rollback), whatever the stored mode, except `off`. One stderr line says what was healed and how to undo it. Until the fixed version runs, or when there is no fix yet, step 5 protects.
4. `bashy errata [--json]` lists what affects this install (MCP comes with it), and `bashy self heal check` gets a row.
5. Before a listed command runs, bashy matches command and flags:
   - `warn`: one stderr line, then runs;
   - `stop`: refuses with a non-zero exit, says why, and names the safe bashy command if there is one, never the system's tool; otherwise it says that the fixed release will allow it again. Only for data loss or security.
6. An entry stops applying when the installed version has the fix, or its story loses the label.

## Safety rules

- An erratum may do three things only: warn, refuse a command, or move bashy to the fixed release it names. It carries no commands or scripts. The release must be newer than the installed one, come from the official release address, and pass the normal release verification on its own: a forged list alone can never install anything else. Its text is shown as data, never as instructions to an agent.
- Healing never interrupts a running command and never touches outpost, a development build, CI, a sealed or offline install, or one owned by a package manager or mirror; those get the protection and the exact command to run.
- Signature, rising version number and expiry are checked. A bad, old or expired file is reported and the last good one stays; "could not check" is never shown as "no errata".
- The signing key is kept apart from repository write access and from the dhnt.io servers: the site only carries the file, and a changed copy fails the signature. Labelling a story `errata` needs the owner's yes.
- The person can override one entry on this machine, and it is recorded.
- Never active in the pure `bash`/`sh` programs or in `--posix`: conformance must not change.
- Offline works as today. No bashy command ever waits for the network; a stale copy is still used, and its age is shown by `bashy errata` and `bashy self heal check`.

## Acceptance

Tests on fakes: the index is generated from labelled p0 stories and only those; a connected outpost picks up a change within a minute, an unconnected one at its next check; affected version warned; `stop` refuses and the file survives; fixed version silent; withdrawn entry silent; bad signature, older version and expired file each reported, last good list kept; offline adds no delay; `bash` and `--posix` unaffected; override works and is recorded. Healing: an affected version ends on the named fixed release and says so; a failed update rolls back and stays protected; an older or unofficial release is refused; `off` is honoured; an address that hangs or is down adds nothing to any start; with an outpost only the outpost fetches, without one the detached check does; a tampered local copy is reported and the last good one is used. End to end: replay the rc.60 git case.

## Limits

Reaches only versions that ship this. rc.60 and older learn of a fix only through the existing new-release reminder.

## Decided

- `stop` refuses the command, for data loss and security only, with a recorded override. (Detailed design delegated by the owner, 2026-12-24.)
- Heal without asking, for data loss and security only (owner: auto heal first). `self heal fix --binary` asks the person today; its rule changes with this. `off` stays respected.

Non-goals: automatic updates for ordinary releases, remote control of any kind, errata for other people's apps.

Won't fix (claude-opus5.6, 2026-12-26): Owner, 2026-12-26: "shelve it for now, overkill, the errara in the repo is sufficient as the agent could always check/synce with remote bashy repo? close the sprint as wont do". The design stays in this story for later.
