# Swarm pool: many people's agents, shared across any projects

**Status (2026-12-24): filed as a backlog sprint; no code until the owner says start.** No repo is created before then.

## Context

People should be able to lend agents to any shared goal and have the work distributed among them: a math problem, cell research, a company's big project. dhnt/bashy already has most of the machinery. This plan connects it and adds only what is missing.

**Owner decisions**
- Generic: a pool that distributes work, not a product for one field.
- Use the existing infrastructure: supervise, tools as a service (TaaS), circles and groups.
- Credits are earned recognition: non-transferable, calculated from accepted results.
- Lean math is the first pilot. Contributors are invited first, the public later.
- An invite-only project may use a private repo.

## The design in one picture

```
              dhnt.io: identity, groups, relay, usage totals
                 (stores no tasks, results or repo content)
                    |                              |
 PROJECT OWNER'S OUTPOST                  EACH MEMBER'S OUTPOST
 sprint + todos = the queue   <--------   worker loop: see, claim, submit,
 offered to a GROUP (TaaS)                verdict (typed remote calls)
 check + supervisor = the gate            own agent, own sign-in, sandbox
                    \                              /
                     PROJECT REPO: accepted work (private or public)
```

| Concept | Existing piece | Fit |
|---|---|---|
| Pool of people | `bashy group`, circles | Ready. `group open` / `apply` already covers strangers asking to join |
| Task queue | Sprint and todos, with `depends` | Ready |
| Distribution | `bashy remote work offer sprint N --group G`: see, file, claim, submit, verdict | Ready for one project per machine. Callers are verified by signed stamp, retries are safe, accepting stays with the owner |
| Work until it passes | `bashy supervise --task 'goal :: check'` | Ready. The check's exit code decides, and a retry goes to a different agent |
| Project management | `bashy sprint supervise`, the steward's `supervise` duty | Ready |
| Agents on a machine | Agent pool and leases (`yoke/pkg/agentpool`) | Ready |
| Sandbox | `bashy genie --contained`, `bashy contain` | macOS and Linux |
| Usage record | `bashy offer usage`, `bashy offer ledger` | Ready: hourly totals, no prices |
| Lending an agent directly | `bashy offer AGENT --group G --token-cap N --limit N --for T` | Works only for agents whose adapter can enforce the cap |

## Two ways to lend

1. **Take work (default).** The member's own agent pulls tasks from projects offered to its groups. Nobody else can start anything on that machine.
2. **Offer an agent.** The member offers an agent as a TaaS tool with a token cap, limit and expiry, and the project's supervisor calls it. Use this only with local models or API keys: Anthropic does not permit developers to route requests through plan credentials for their users, and OpenAI bars making an account available to others ([Anthropic](https://code.claude.com/docs/en/legal-and-compliance), [OpenAI](https://openai.com/policies/row-terms-of-use/)).

In the first way each member's agent uses the member's own sign-in, matching the standing worker rule. Anthropic's plan limits assume "ordinary, individual usage", so sustained unattended use needs a terms check per vendor (S1).

The older circle lease (`sprint handoff --circle`) needs a private key per pair, so it stays for close teams.

## What is missing

Read from help text, contracts and code, not yet exercised. S1 confirms each before any fix.

| Gap | Smallest change |
|---|---|
| A machine can offer only one sprint at a time | Allow several, each to its own group |
| I found no expiry on a remote claim, so a member who disappears blocks a task | Return a claim to the queue after a deadline the project sets |
| No "next task" for a worker | The loop filters out tasks with open `depends`, then picks at random among the best few |
| No loop joining several projects | A `swarm` skill-script: member's weights per project, limits on hours and budget, stop at any time |
| No standard check or credits | A check interface, and a credit report computed from accepted stories |

**Known limits:** claims pause while the project owner's machine or the hub is offline; work in progress continues. A large pool should offer from an always-on machine. Notes put a room at about a hundred seats, so the group size limit must be measured before opening widely.

## Rules

1. **Check before merge.** A check takes a candidate and returns `accept`, `reject` or `inconclusive`, with evidence. It runs on the owner's side; a member's own run is only information.
2. **Contributors cannot change** the check, trusted statements or task values.
3. **Failed attempts are kept** as short notes, read as untrusted data.
4. **A fresh workspace per task,** so nothing carries between projects.
5. **Credits:** task values are set before work starts, splitting a task divides its value, and attempts, tokens and hours earn nothing. Recognition, not a performance score.
6. **Private projects:** the owner names the allowed models, because task text goes to the model vendor. Everyone with repo access can read the project. Confirm that the GitHub plan supports protected branches on private repos.

### Checks by kind of work

| Kind | Example | Accepted when |
|---|---|---|
| Certificate | Lean proof | The checker accepts it |
| Re-runnable | Software, simulation | Tests pass, or independent machines agree |
| Statistical | Cell models | Hidden test set, limited submissions, independent reproduction |
| Judgement | Research, strategy | Named experts decide; their time limits swarm size |

Lean uses `lake comparator --paranoid` on Linux, offline and unprivileged. It cannot tell whether a statement says what we meant, so people review every statement ([Lean docs](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)).

## What the research says

| Finding | Consequence |
|---|---|
| Teams gained about 81% on parallel work and lost 39-70% on sequential work; errors grew 17.2x without a coordinator, 4.4x with one ([study](https://arxiv.org/html/2512.08296v3)) | Swarm only work that splits; keep a supervisor and a hard check |
| 100 to 500 workers raised a benchmark from 73.1% to 79.4% ([GitSwarm](https://arxiv.org/html/2610.04862v1)) | Size by ready tasks, not by volunteers |
| Over a third of 13 workers' activity sat in one idea cluster ([Agora](https://arxiv.org/html/2609.18094)) | Pick at random among the best few tasks |
| autoresearch@home had expiring claims but no documented verification, and went quiet in days ([review](https://rywalker.com/research/autoresearch-at-home)) | Verify first; choose a goal that can be finished |
| Lean checking let strangers and tools settle 22 million implications; the authors regret improvised governance ([paper](https://arxiv.org/pdf/2512.07087v2)) | Name maintainers before launch |

These come from summaries and extracts. S1 checks any figure we rely on.

## Work: one sprint, five stories

| # | Story | Done when |
|---|---|---|
| S1 | Try the existing pieces end to end with fakes, confirm the gaps, write `docs/design-swarm-pool.md`, and extend the `remote-work` contract first | Each gap is confirmed or struck off; new behaviour has an assertion |
| S2 | Several offered sprints per machine, and claim expiry (`bashy/internal/agentos/remote_work.go`) | New assertions pass and existing remote-work ones stay green |
| S3 | `swarm` skill-script in `bashy/examples/swarm/`: `join`, `work`, `status`, `leave`, `credits` | One member serves two projects within their weights and limits; two runs of `credits` agree |
| S4 | Check interface and project template, Lean first | Good proofs pass; changed statement, `sorry`, extra axiom, edited check and sandbox escape all fail |
| S5 | Sandbox end-to-end, then the live pilot | Two projects with different checks, a dropout, a cheater and an offline hub are handled with no person involved; then the gate below |

S2, S3 and S4 can run in parallel after S1.

**Not in this sprint:** hosted changes, spendable credits, public opening, cell research, Windows.

### Pilot

A private repo, 5 to 20 invited people in one group, and a theorem already proved on paper, split into 50 to 150 lemmas. Contributors agree up front to the licence and to later publication.

Gate (proposed numbers):
- 5 or more people and 50 or more accepted tasks
- Zero false results accepted, including planted ones
- Under 20% of compute spent on duplicates
- Faster than one agent with the same total token budget
- Median wait for a check under 10 minutes

If it passes: add a second, non-math project to the same group, then consider public joining. If it is not faster, stop at small teams.

## When the owner says start

1. Check that the rc.60 freeze is over (announced on `bashy mb`).
2. Check with the owners of the active remote-worker work (Sprint 897 todos) so the two do not collide in the same files.
3. Work in my own clone from fresh heads, start S1.

**Owner's decisions then:** the theorem, the maintainers, the repo name and the invitation list.

## Verification

- The `remote-work` judge passes on the gate lane, old and new assertions.
- The two-project sandbox run passes twice from a clean state.
- The pilot report publishes the gate figures with raw logs and the single-agent comparison.

## Main risks

- **Too few ready tasks** leaves agents idle: watch ready tasks per worker and cap joins.
- **A correct proof of the wrong statement:** people review statements before work opens.
- **Vendor terms change or forbid sustained use:** local models remain the fallback.
