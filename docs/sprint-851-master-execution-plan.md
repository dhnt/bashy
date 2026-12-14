# Sprint 851 master execution plan: the autonomous feedback loop (MVP)

Status: plan, 2026-12-13. Owner go given the same day. Sprint 848 runs the
evidence and end-to-end verification for the same loop; its assessment is
private and is not mirrored here.

## Goal

dhnt/bashy runs on autopilot for itself and for any app or tool it shapes.
Defects, runtime signals and new ideas become decisions and changes made by
agents. A person is asked only go/no-go, credentials, policy or budget, in
plain words. Most of the work is done by AI tools anyway; the loop removes
the person from the routine part.

Just enough, no spree: this plan adds the missing links and nothing else.

## Design: one pipeline, three loops

```
signal ──► intake ──► decide ──► act ──► verify ──► lesson
```

| Stage | What runs it (existing unless marked) |
|---|---|
| signal | panic (new capture), self-heal events (new capture), OTel failed and `run.anomaly` spans (new sweep), idea feed (new preset) |
| intake | `feedback.Capture` → `issue.File`: dedupe by signature, recurrence reopens (L1), local filing (L5) |
| decide | precedent lookup and shape check (L2), then research: code → GitHub issues / web, cited (new); workaround first (new); small fix over redesign (new) |
| act | within the host autonomy level: weave fix, root cause and minimal change in the brief (new consumer); above it: an A/B/C card |
| verify | the PR lane and postmerge auto-revert (existing) |
| lesson | decisions written back as precedents (L3) and read before asking (L2); loop measures (L8) |

- **Heal / repair** is the whole pipeline on a defect.
- **Learn** feeds OTel signals into intake, and lessons back into decide.
- **Improve** is research in decide, plus the idea feed as a signal. An
  idea gets a spike only for a measured gap. Otherwise it becomes a parked note.
  An idea never codes directly and never adds a dependency.

## Stories (dependency order)

| # | Story | Item | Repos |
|---|---|---|---|
| 0a | Evidence: one fixture per loop through today's code; record where each breaks. A story whose gap is already closed is closed on that evidence. | Sprint 848 (evidence stories) | — |
| 0b | Root-cause the OTel outage: no failed spans kept since about 2026-11-22 | a67c0b93 | yoke, bashy |
| 1 | Intake: panic capture; outpost rollback/quarantine and weave needs-steward; OTel sweep of failed and anomaly spans | bc6153b7, 239197ab | bashy, yoke, outpost |
| 2 | Decide: research with citations, workaround first, small fix over redesign | 4fe66098 | yoke, Bash# skill-script |
| 3 | Act: triaged bashy-source item becomes weave work within the autonomy level | 81a6db8e | yoke, bashy |
| 4 | Rule: "just enough" built into every manager, worker and shaping brief | 7c61e354 | yoke, bashy kb |
| 6 | Idea feed: GitHub search + arXiv, relevance to declared interests, spike or park | 7cd43f0f | bashy (preset + skill-script) |
| 5 | One sandbox end-to-end run: an injected panic and an OTel anomaly each go from intake through research and fix to merge, and the lesson is read back on recurrence. A matching idea becomes a spike, and an unrelated one is parked. | Sprint 848 (verification story) | gate host, fakes only |

Order: 0a, 0b → (1 ∥ 4) → 2 → (3 ∥ 6) → 5.

## Out of scope (backlog, unchanged and open)

`bashy events` (038db12a), `issue flow` (9ab71e9e) and its stage view
(5a90258f), the computed spree check (413d3d0b; the rule reaches agents
through story 4), steward findings intake (F2.3, 62ae70f0), `bashy source
add` (F2.4), model training (N7), `shape evolve` (E.3).

## Acceptance

- Story 5 passes on the gate host with fake agents, a fake owner and fake
  feed APIs: zero routine questions to the fake owner, and one decision per
  genuine exception.
- Each story passes its own acceptance and the relevant regression tests;
  previously green tests stay green.
- `bashy mod drift` is clean for bashy, yoke and outpost; umbrella pins are
  at heads.
- Nothing is deployed: the change ships with the next release train.

## Execution rules

- Start each story on current heads; producer (yoke) pushed before
  consumer pins; claim pin bumps (`bashy claim`), announce on `bashy mb`.
- Heavy tests on the gate host; no containers or VMs on the dev box.
- Root cause before any fix; a venue fault is fixed in the venue.
- Measures come from the existing loop measures (`feedback status --loop`);
  no new metric code.
