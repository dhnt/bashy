# Plan: test the cross-outpost worker in a startup setup

Owner request, 2026-12-15. Sprint 896.

**Correction.** The first version of this plan designed a new mechanism.
That was wrong: the machinery across vendors and across outposts is
already built, and the owner said so. The assistant had not checked. This
version tests what exists in the setup a startup would have, and files
what the test finds.

## The ideal this serves (owner, 2026-12-16)

"The real power is to make the cross vendor, cross outposts, cross owners
work in a dhnt/bashy circle or group, a startup or CS student setup, and
all agents work together seamlessly as one big team on any company
project, and maximize its resources: combined CPU, memory, disk, LLM
tokens. So every startup would love to see and stay with dhnt/bashy."

One team, three crossings, one pool:

| Crossing | Meaning | State on 2026-12-16 |
|---|---|---|
| vendors | agents of any vendor in any seat, reviewing each other | works on one outpost; rotation being measured (`reference-conducting-model-2026-12-15.md`) |
| outposts | a sprint's seats land on whichever machine has room and fits the work | built for macOS serving one vendor (Sprint 872); Linux added; native Windows, other vendors on subscription sign-ins, and placement in progress (Sprint 897) |
| owners | members of a circle lend seats to each other under their own approval and limits | built and sandbox-tested with two owners (Sprint 872); real use not yet |
| pooled resources | CPU, memory, disk and model quota of every member machine counted as one supply | each outpost counts only its own; no spill-over |

The proof case is our own day: on 2026-12-16 the dev box refused new
workers for lack of memory and disk while another outpost of the same
owner sat idle with a signed-in agent tool. In the ideal, the dispatch
would have placed that worker there by itself.

**Correction, same day.** The table above and the paragraph below were
written without inspecting the code, and the owner corrected it: work
across vendors, outposts and owners in a circle or group has been
supported for some time. The "State" column is to be replaced by an
inventory of what exists; nothing here is to be built until then.

What "seamless" was said to require beyond what is filed (unverified): when a machine has no room
or does not fit the work, the dispatch places the seat on another machine
of the circle that does, without the manager choosing or asking, inside
each owner's approval rule and limits; and a manager sees one supply of
seats and quota for the circle, with each member's share and use
recorded. This is story `aaee4512bf4e`, widened and raised to p0.

## What exists

Sprint 872 (done 2026-12-14), described in `design-fleet-dispatch.md`,
"Sprint 872: leases across outposts in a circle":

| Step | How it works today |
|---|---|
| A machine offers its spare agent seats | its pool advertises capacity to members of the same circle or group only; `bashy sprint pool-serve CIRCLE MEMBER` on the serving outpost |
| A manager on another outpost asks for one | `bashy sprint handoff N --to band:L4 --circle NAME --todo STORY --reviewer SEAT -m BRIEF` |
| The serving side agrees | a matching rule in that outpost's `approve-rules.yaml` and a separate decision by its owner on the exact request; membership and authenticity are checked; the hub is an untrusted relay |
| The work | the worker runs on the serving outpost in a fresh clone, confined to it, and pushes one review branch |
| Review and record | the reviewer accepts the branch as any other; both owners keep a signed standing record |

Tested in the sandbox with two owners and stand-in agents.

## The startup setup to test

| Setup | Who | Why |
|---|---|---|
| A | one owner, two outposts (a laptop and a second machine) | the owner's request: use every machine the owner has |
| B | a small team: two or three members, one circle, one outpost each | a startup's team |
| C | mixed operating systems: the story's system decides the serving outpost (Windows work on Windows, macOS work on a Mac, heavy suites off the laptop) | the owner's stated preference |

## We are the first startup to test it on (owner, 2026-12-15)

dhnt bashy is itself a startup with one owner and several outposts: the
dev box, a Linux build and gate host, a Windows host, and others. That is
setup A for real. The real test is therefore our own sprint work: managers
on the dev box, workers on the owner's other outposts, with real stories
from the board. It also takes load off the dev box, which was at 98% disk
on the day this was written and is not meant to run builds or tests.

Several owners (setup B) must work too; it is covered in the sandbox with
stand-in owners first, since we have one owner today.

## Requirements of a startup setup (owner, 2026-12-16)

Two things a startup has as a matter of course, so the lease across
outposts must work with them. Both were found missing and are p0 on
Sprint 897:

| Requirement | Why it is common | Story |
|---|---|---|
| A native Windows machine serves a worker | a team's machines are mixed; Windows work belongs on Windows | `771404e3157b` |
| A worker runs on the serving machine's subscription sign-in, with no API key | a startup pays for seats in the vendors' plans; nobody provisions a metered key per machine | `41840344ad57` |

They are requirements of the use case, general for any member or team,
and they join the acceptance below.

## Known limits to confirm, from the existing design text

These are read from the document, not yet observed:

1. **Serving host.** "The host currently offers only Codex on macOS with
   native containment. Other bindings and platforms fail closed." If so,
   a Linux or Windows outpost cannot serve yet, and setup C cannot work as
   the owner wants.
2. **Setup by hand.** Each side needs a private `circles.json` entry with
   a pairing key exchanged outside the hub, a dedicated model key and a
   repository token for the serving process. For one owner's two outposts
   that is friction with no security gain over the pairing they already
   have.
3. **Who agrees.** The serving side needs its owner's decision on each
   request. The owner's note is that the remote **steward** approves, by
   the chain of command in reverse; whether a seated steward can be that
   decider today is to be checked.
4. **Choosing the place.** `--circle NAME` picks a member's seat by band;
   nothing found yet picks by operating system or size.

## Stories

| # | Story |
|---|---|
| S1 | Run the existing cross-outpost lease in setups A and B on the sandbox harness with stand-in agents: offer, request, approval, work, pushed branch, review, record, refusal of a non-member. Record each step as passed or failed, and how many hand steps the setup took |
| S2 | Confirm or refute the four limits above at the source and by test, and file each real gap as its own story against this sprint with its evidence. Build nothing |
| S3 | On our own outposts, by the owner's direction: real sprint stories worked from managers on the dev box by workers on the owner's other outposts (the Linux host first, then the Windows host for Windows work). Each serving outpost's steward or owner rule approves. Record per story: where it ran, the hand steps of setup, and the dev box's disk and processor use. Where the current machinery refuses a host, that refusal is the finding |

The gaps S2 files are then ranked like any other work. Nothing new is
designed before the test says what is missing.

## Acceptance

S1's step table and S2's findings are on the stories; every limit is
either refuted or filed. S3: at least one real story of ours is worked on
another outpost of the owner and merged, or the refusal that prevents it
is filed with evidence and ranked. The two startup requirements above hold
on the owner's own outposts: a native Windows outpost serves, and a leased
worker runs on a subscription sign-in with no API key.

## Not in this plan

A new mechanism. The first version's proposal (agent on one outpost,
workspace on another) is withdrawn: the built design runs the whole worker
on the serving outpost, in its own clone, and that already gives the
resource use the owner asked for.
