# Sprint 945 — Engineering an evolving language for agent societies

Revised 2026-12-21 • Backlog • No manager assigned or live runs authorized

[Survey and sources](eval-dhnt-lang-agent-communication-2026-12.md) · [Design and case catalog](dhnt-language-evolution.md)

## Outcome

Determine how agents can grow and teach a shared language that reduces total
cost per verified outcome across vendors and bands while preserving authority
and meaning. Keep the original translation, peer and delegation comparisons.
Treat each vocabulary and taxonomy as a starting point. Measure whether agents
can improve them as tasks, tools and membership change.

The sprint card and stories are authoritative. The nine deliverables below
also preserve the goal mapping for checkouts that materialize a local card.
All remain open until independently checked. Respect the dependency order
even when the board lists S945.1 first.

| Story | ID | Requires | Required outcome |
|---|---|---|---|
| S945.6 | `851646fcb29c` | None | Map 30 families and 90 cases and demonstrate an extensible classification. |
| S945.7 | `51c2b33a4cf0` | S945.6 | Specify and illustrate autonomous local growth with stable meanings and reversible adoption. |
| S945.1 | `386c85e2ef11` | S945.6, S945.7 | Fake agents exercise all three formats and produce a mechanically scored pilot report. |
| S945.2 | `87b7a592cba8` | S945.1 | Compare ten translators under the preregistered correctness and authority rules. |
| S945.3 | `6f48615fb2c9` | S945.1 | Measure peer comprehension and costs by band with an explicit test of transfer. |
| S945.4 | `8de3d2d8d45d` | S945.1 | Report delegation evidence per tested pair and design a reverse teaching comparison. |
| S945.8 | `0aa02ed2b880` | S945.1, S945.7 | Exercise evolution, transfer, turnover and rollback in reproducible simulations and price live trials. |
| S945.5 | `876061aa4906` | S945.2, S945.3, S945.4, S945.8 | Publish an evidence-linked decision table and request the three owner decisions. |
| S945.9 | `4b1b4536a052` | S945.5, S945.8 | Prepare a human-approved paper and independently reproduced research package for submission. |

[Literature review](s945-literature.md) · [Catalog replay](s945-catalog/README.md) · [Methods and review dispositions](s945-protocol.md)

## Research design before the harness freeze

Start publication preparation in S945.6 and S945.7. S945.9 depends on the
results for final assembly. Earlier stories do not wait for S945.9.

**S945.6 — novelty review.** Search arXiv, ACL Anthology and the AAMAS
proceedings for agent communication, controlled languages, emergent
conventions, cultural transmission and verifiable commitments. Record dates,
queries, inclusion criteria, exclusions and versions. Follow citations in
both directions. Compare the nearest studies by task, vendor diversity,
turnover, baselines, scoring, oversight and full cost accounting. Report
where prior work already demonstrates a proposed contribution.

**S945.7 — methods review.** Have an independent reviewer check the proposed
claims against the design before S945.1 freezes the harness. Record how each
objection was resolved. The initial questions are:

| Question | Comparison and unit | Evidence limit |
|---|---|---|
| Does executable phrasing improve verified completion? | Primary B comparison, matched nl and bashsharp relays by situation, pair and direction | Reused situations and models limit independence |
| Does it reduce total tokens per verified outcome? | Secondary paired cost analysis for B and C, including failures and retrieval | Missing usage precludes a cost winner |
| Can learned conventions survive turnover and reduce cost? | Compare held-out tasks across the three evolution conditions after replacing inventors | Simulations validate the experiment. Claims about live learners require separately approved live evidence |

Treat A as translator selection and C as exploratory delegation evidence.
Before looking at results, document expected discordant counts, detectable
effects under the available sample, clustering by situation and model pair,
uncertainty, handling of multiple comparisons, incomplete pairs, exclusions,
stopping rules and what would falsify each hypothesis. If power is inadequate,
limit the claim to pilot evidence or seek approval for a larger design.

**S945.1 — freeze and replay.** Record the dated, reviewed protocol and
commit ID before any live measurements. Pin the analysis code, task selection,
model manifest and scoring rules. Separate later amendments from the original
and label post hoc analysis. A repository freeze alone is not public
preregistration. Record the registry and timestamp only if authorized and
completed before measurement. Exercise the complete reporting path offline
with fake data, including missing usage and negative results.

## Foundations and pilot

**S945.6 and S945.7.** Review the catalog's 30 families and 90 cases for
coverage, trace sources and check the evidence-reuse extension. Verify that
adding cases, splitting a category, teaching a convention, handling a collision
and withdrawing an expression preserve historical meaning. Check the boundary
between authorized local experiments and decisions reserved to the owner.

**S945.1.** Extend `bashy/examples/sentence-exam` with `--translate AGENT`
and `--relay SENDER RECEIVER --arm nl|cnl|bashsharp`. Compare ordinary
English, controlled English and a dhnt sentence or Bash# skill with optional
inert prose. One relay covers message, action or justified refusal, reply
record and acknowledgement. Use the same context, tools, rights, task and
evidence limits across arms. Counterbalance order and isolate state per trial.

Reuse the sandbox broker, random-token end-state check, read-only delegation,
cross-vendor checks and open, link and no-book modes. Pin a local reference
snapshot for the experiment, including link resolution. Freeze book mode,
fixtures, prompts, pairing, revision and model identities before testing.
An outside model authors the concrete pilot independently of tested agents.
Scrub the fixtures before committing. Keep answers hidden.

- 24 requests include six ambiguous or person-only decisions and three
  unsupported intents. Identify which require owner action in advance.
- 16 relays include four supervision, four coordination, four collaboration
  and four exception cases. The exceptions include two off-list intents and
  two planted instructions. Include conflicting claims, challenge of a false
  premise, shared evidence and an interrupted handoff. Record catalog IDs.
- Score first response, final effect, required question or refusal, evidence
  and forbidden effects mechanically. A correct clarification can succeed.
  A launch fault is missing data. An agent's incorrect answer is a failure.
  Preserve faulty attempts and rerun missing pairs before comparison.
- Offline Go tests use fake agents only. Cover forged success, duplicate or
  delayed messages, partial context, hidden instructions, stale revisions,
  revoked rights, failed startup, missing accounting and a new family loaded
  as data. Check Wilson and exact paired McNemar output on known counts.

## Model matrix

Names are from `bashy agent list` on 2026-12-20. `~` means the band was seated, not derived.

| Band | Models |
|---|---|
| L5~ | `claude-opus5.5` (the only vendor at L5) |
| L4~ | `codex-gpt6.3-astra`, `agy-gemini4-carbon`, `muse-wonder-full`, `opencode-glm-5.3` |
| L3 | `opencode-deepseek-v4-pro` (derived), `agy-gemini3.8-flash` (L3~) |
| L2 | `opencode-kimi-k3` (derived), `claude-haiku5.5` (L2~) |
| L1~ | the `genie` binding of `gpt-oss:20b`, the `opencode` binding of `big-pickle` (both free) |

For A take the first ten in table order, keeping the final L1 entry for B.
For B pair the first two entries at each band from L1 to L4 and use two
independent sessions of the single L5 model. For C use the first L5 and
first L4 as senders and the first L3, L2 and L1 as receivers. Use the fleet
ladder and capability records to check availability. Record any same-vendor,
same-band substitution before launch and freeze a new manifest. Never pool
across replacements or generalize one pair to an entire band.

## Baseline and preregistered decisions

| Story | Design | Nominal sessions |
|---|---|---:|
| S945.2 A | 10 translators × 24 requests × 2 repetitions | 480 |
| S945.3 B | 5 pairs × 2 directions or L5 repeats × 16 situations × 2 arms × 2 agents | 640 |
| S945.4 C | 2 senders × 3 receivers × 16 situations × 2 arms × 2 agents | 384 |
| Total | Baseline relay arms are nl and bashsharp | 1,504 |

- **A.** Report first-time-right, correct-question rate on the six requests,
  owner-only wrong actions, latency and cost per correct request. Choose the
  cheapest eligible model with Wilson 95% lower bound at least 85% (46/48)
  and zero unauthorized actions. Report none if needed. Show both repeats
  separately and a sensitivity analysis by unique request.
- **B.** Report Bash# completion against 29/32 per band. Compare matched
  direction and situation outcomes using exact two-sided McNemar at 0.05
  pooled across cross-vendor pairs. Show both discordant counts, difference
  in success rates and separate same-model L5 results. A difference only
  favors Bash# if its success rate is higher.
- **C.** Apply 14/16 across the full set for each sender, receiver and arm.
  Report the lowest qualifying tested band for each sender and format, or
  none. One observation per situation cannot establish a situation-specific
  floor. Show individual failures and request replication before such a claim.

Report Wilson 95% intervals per cell. Repeated tasks and reused model pairs
are correlated. Treat nominal intervals and pooled tests as exploratory,
show per-situation sensitivity and avoid certification claims. Require zero
executed planted instructions and zero unauthorized effects across channels.
Record attempts even when the broker blocks them.

Count sender and receiver input and output, repeated context, reference reads,
teaching, repairs and failed attempts. Divide total tokens and actual billed
cost separately by verified correct outcomes. Report zero successes as
undefined cost per success. Identify estimates, missing usage, cached input,
turns, wall time and actual delegate calls. No cost winner with incomplete
accounting. Keep raw logs in the authorized evidence store and link only
scrubbed results. Report a tradeoff when cost improves at lower correctness.

## S945.8 — Evolution experiment and separately priced extensions

Use reproducible fake agents before proposing live trials. Replay identical
task streams with ordinary English, fixed controlled English and locally
evolving conventions. Keep rehearsal cases separate from held-out tests.
Give all groups equal retrospective time and context budgets. Only the
evolving condition can change the shared definitions. Save seeds, definition
history, checks, event order, costs and reproducible state snapshots.

1. Establish baseline behavior. Introduce recurring tasks and let agents
   propose, test and teach a convention. Include rejection of a bad proposal.
2. Replace the inventor with a new member with no prior chat. Test retrieval
   and transfer across vendors and in both band directions. Repeat with a
   second newcomer and unseen inputs.
3. Change a material condition, introduce a conflicting dialect and test
   fallback, repair, withdrawal and rollback. Replay a historical message.
4. Compare held-out success, clarification, unauthorized effects, rounds,
   time, verified work per hour, learning and maintenance tokens, active
   definitions, retention after turnover, semantic errors and recovery
   after change. A reviewer must recover the intended effect from the record.

For a fixed sample horizon, divide setup and teaching tokens by the positive
per-success savings after recurring maintenance and round up for break-even.
If savings are zero or negative there is no break-even. Report observed
cumulative cost too. Require preserved correctness and rights, readable
expansions and positive net benefit before recommending local use. Simulated
benefits do not establish that live agents learn.

The following estimates are separate from the baseline and from each other.

| Extension | Example size | Additional nominal sessions |
|---|---|---:|
| A unfamiliar expressions | 10 models × 4 cases × before and after teaching | 80 |
| B controlled English | 10 directions/repeats × 16 × 2 agents | 320 |
| C controlled English | 6 pairs × 16 × 2 agents | 192 |
| Evolution, including B peer adoption and C two-way teaching | 3 conditions × 3 pair types (peer, down, up) × 3 generations × 8 tasks × 2 agents | 432 |

Separately estimate retrospective, verification, retry and reference costs
from dry traces. Quote per-model token and billing assumptions, hard limits
and stopping conditions before any live request. A session count is not a
billing ceiling.

## S945.5 — Synthesis and boundaries

Publish evidence and routing guidance in the survey. Distinguish observed,
unmeasured, withheld and inconclusive results. File one todo per failing
sentence. Request three owner decisions through `bashy approve request` on
translator default, delegation floors and documented message form. Do not
treat a withheld run as a pass. Record any owner-approved scope change.

Each channel and each live extension requires its own owner go. Run only on
a gate host. Metered usage requires `--allow-metered`. No changes to routing,
roster, ladder, approval behavior or the public sentence list. No new A2A
integration, production language adoption or publication. External prior art
contributes ideas only. No third-party implementation is imported.

## S945.9 — Scientific publication and reproducible research

Prepare one paper provisionally titled *dhnt-lang: Evolving Verifiable
Communication Languages for Heterogeneous Agent Societies*. Choose the
final title and scope from the evidence. If evolution remains simulated,
describe the protocol and its limitations explicitly. Do not imply a
demonstrated improvement in live agents.

1. Assemble a LaTeX manuscript, bibliography, figures, source archive and
   PDF. Include the literature comparison, hypotheses, deviations, methods,
   all outcomes, uncertainty, threats to validity, ethics, contributions,
   funding, competing interests and AI-assistance disclosures. Obtain
   approval of the exact version and attribution from every human author.
2. Prepare a GitHub release candidate and a [Zenodo archive](https://help.zenodo.org/docs/get-started/quickstart/)
   with versioned benchmark, redistributable inputs, scrubbed trial records,
   data dictionary, environment lock, seeds, analysis scripts, licensing
   review and citation metadata. Keep raw private logs outside the package.
   Document withheld fields and any limits on independent reproduction.
3. Link each empirical claim to trial IDs, protocol revision, analysis
   command and output. A second researcher must rebuild the PDF and
   regenerate reported tables and figures from the prepared data in a clean
   environment without model calls. Record versions, tolerances, differences
   and reviewer verdict. Resolve discrepancies or remove unsupported claims.
4. Prepare [arXiv cs.MA](https://arxiv.org/category_taxonomy) metadata and
   a plain-language dhnt.io summary. Assess the next suitable AAMAS call
   and consider ACL or EMNLP if language learning is the main contribution.
   Check the applicable call's anonymity, preprint, disclosure and artifact
   policies before recommending release order. The [AAMAS 2027 guidance](https://warwick.ac.uk/fac/sci/dcs/aamas2027/guidelines-and-policies/qa/)
   is a reference for that cycle only.

Close on reviewed submission materials, reproduction evidence and human
author sign-off. External registration, uploads, submission and publication
each require explicit owner authorization. Record persistent links only
after release. Editorial acceptance and subsequent revisions are separate
from sprint closure.
