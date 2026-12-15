# Plan: a worker whose workspace is on another outpost

Owner request, 2026-12-15. Sprint 896. Design by the assistant seat on the
owner's notes; the details below are a proposal until story S1 has checked
them against the code.

## The idea

An owner usually has more than one machine. Today a sprint's manager and
all its workers run on one outpost, which becomes the limit: on
2026-12-15 the dev box ran at 98% disk and refused pool seats for lack of
processor time while the owner's other machines were idle.

A **remote worker** separates the two things a worker needs:

- the **agent** (the vendor tool and its sign-in) keeps running where the
  sprint manager is;
- the **workspace** (checkout, build, tests) is on another paired outpost
  of the same owner.

That uses every machine the owner has, and it puts work where it belongs:
a story about Windows is built and tested on the Windows outpost, a macOS
story on a Mac, a heavy suite on the machine with the room for it.

The owner's two requirements:

1. The manager is on one outpost and the workers' workspaces on others.
2. The resource is acquired through the chain of command, in reverse: to
   place work on a remote outpost, **that outpost's steward approves**.

## Why it matters for a small team

A startup has a few machines of mixed kinds and pays for hosted build
minutes to cover what it lacks. This lets its agents use the machines it
already owns, including the one Windows box or the one Mac, with nothing
rented. It is general: any member with two paired outposts gets it.

## What exists to build on (to be confirmed in S1)

| Need | Existing piece |
|---|---|
| Two outposts of one owner that trust each other | pairing; the owner's outposts already reach each other over the mesh |
| A request that climbs or descends a chain and is decided by a steward | the needs requests of `bashy approve`, with a route per request and risk tags |
| A lease on a shared machine | `bashy claim` on a host |
| A workspace that is isolated and disposable | `bashy weave` |
| Running a command on another outpost under a cap | the gateway and tool-as-a-service path, metered in the usage ledger |
| Offering a machine's capacity | `bashy offer`, which shares and meters |
| Knowing a seat is making progress | the progress record of Sprint 895 |

Not found on a first look: a way for `bashy sprint assign` or `bashy weave`
to name another outpost as the place of work. That is the gap.

## Design (proposal)

**1. Ask.** The manager states what the story needs as data: operating
system, rough size (build, test, heavy suite), time. `bashy` proposes a
venue from the owner's outposts and their live gauges; the manager may
name one.

**2. Approve, by the chain in reverse.** The request is a needs request of
a new kind, `workspace`, sent to the remote outpost. It enters at that
outpost's outermost link and lands on **its steward**, which decides from
its own gauges and its own rules: grant, grant less, or refuse with the
reason. A grant is a record on both outposts: who, which repositories,
how many seats, limits on processor, memory and disk, and an expiry. No
steward seated there means no grant; the request waits or goes up that
outpost's chain. Nothing is taken by reaching in.

**3. Work.** The remote outpost creates a weave workspace from the pushed
heads. The worker's shell and file tools are bound to that workspace
through the gateway; the agent itself does not move, and neither do its
vendor credentials. Results come back the way all work does: as commits
pushed from the workspace. Files are not copied between machines.

**4. Watch.** The manager watches the remote worker with the same
progress record and the same ladder as a local one (Sprint 895). The
remote steward watches its own machine and may shrink or end a grant; the
worker is told and the manager reassigns.

**5. Release.** On hand-back, expiry or revocation the workspace is
removed and the grant closed on both sides. A grant never outlives its
expiry.

**Settings**, by flag, environment variable, settings file and shipped
default: whether an outpost accepts workspace requests (default on for
the same owner's outposts), its limits per grant and in total, and the
operating system and labels it advertises.

## Stories

| # | Story |
|---|---|
| S1 | Survey and design check: what the gateway, weave, claim, offer and approve paths already do toward this, the smallest addition, and anything in the proposal above that the code contradicts. A written finding; nothing built |
| S2 | The workspace request and grant: the `workspace` kind, routed to the remote outpost's steward, decided from its gauges and rules, recorded on both sides with limits and expiry; refusal and revocation |
| S3 | The remote workspace: created on the granted outpost from pushed heads, the worker's shell and file tools bound to it, results returned as pushed commits, removed on release |
| S4 | Placement by need: a story's operating system and size as data; `bashy` proposes the venue; a Windows story goes to a Windows outpost, a macOS story to a Mac, a heavy suite off the manager's machine |
| S5 | Watching across outposts: the progress record and the stall ladder work for a remote worker; the remote steward can shrink or end a grant and the manager reassigns |
| S6 | Sandbox test with two stand-in outposts of one owner: grant, work, refusal, revocation, expiry and cleanup; no real second machine, no person present |

## Acceptance

The sandbox test of S6 passes. Then, on the owner's real outposts with the
owner's go: one sprint story is worked by a worker on the manager's
outpost with its workspace on another outpost, approved by that outpost's
steward, and merged; the dev box's disk and processor use for that story
is near nothing.

## Not in the first slice

Another owner's outpost (a teammate lending a machine): the same request
crossing an owner boundary, where the lender's chain and metering decide.
Moving the agent itself. Any change to who may decide what.

## Risks

- **Latency.** Every tool call crosses the mesh. A chatty worker will be
  slower than a local one; S1 measures it.
- **A second copy of the truth.** Only pushed commits count. A workspace
  that dies loses nothing that was pushed.
- **Reach.** The grant is the cap: the worker can touch the workspace and
  nothing else on that outpost.
