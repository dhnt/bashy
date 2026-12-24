# Sprint 945 literature review — what evidence would distinguish dhnt-lang?

S945.6 • 2026-12-22 • [Survey](eval-dhnt-lang-agent-communication-2026-12.md) · [Interaction catalog](dhnt-language-evolution.md) · [Study plan](sprint-945-master-execution-plan.md)

Agents have already negotiated reusable protocols across model families,
transmitted conventions to newcomers and reduced communication costs. **The
open question for Bashy is whether a newcomer can recover the exact authorized
effect of a local convention after its environment changes, at lower total
cost per verified success.** This is a candidate research question. It would
require live evidence beyond an offline demonstration.

## Search and selection

On 2026-12-22 we used domain-restricted web search, then inspected the
linked papers, abstracts and relevant methods, results or reference sections.
These are the discovery and citation queries for this focused comparison.
Repeat each with the indicated domain restriction. Search indexes and rankings
change, so the links below identify the actual evidence set.

| Source | Query text following the site restriction |
|---|---|
| `site:arxiv.org` | `multi-agent communication conventions language protocol token cost benchmark cross-model` |
| `site:arxiv.org` | `emergent language cultural transmission LLM agents generations` |
| `site:arxiv.org` | `"controlled natural language" executable agent action planning LLM` |
| `site:arxiv.org` | `"Multi-Agent Cooperation and the Emergence of (Natural) Language" Lazaridou` |
| `site:aclanthology.org` | `multi-agent controlled natural language communication protocols agents` |
| `site:aclanthology.org` | `emergent communication cultural transmission conventions iterated learning` |
| `site:aclanthology.org` | `"controlled natural language" executable formal specifications logic translator` |
| `site:ifaamas.org` | `proceedings AAMAS verifiable commitments agent communication protocols compliance` |
| `site:ifaamas.org` | `proceedings AAMAS emergent conventions language agents learning` |
| `site:ifaamas.org` | `proceedings AAMAS executable protocols agent messaging commitments logs Singh` |

Include work available by the search date that supplies a formal mechanism,
a measured comparison, a transfer test or a negative result relevant to the
proposed claims. Include older neural games as controls on interpretation.
Exclude vendor announcements, uninspectable claims and transport-only
comparisons from the empirical matrix. For example, the abstract of the
[orchestration pilot, v3](https://arxiv.org/abs/2603.22823v3) describes an
architectural comparison rather than a fixed-topology language intervention.
For two unavailable proceedings PDFs, searching
`"Evolving Protocols and Agents in Multiagent Systems" pdf` and
`"Azorus: Commitments over Protocols for BDI Agents" pdf` without a domain
restriction recovered the authors' copies below.

Seed the comparison with Agora, AutoForm and CLSR from the survey. Prefer
proceedings versions when identified. Count [arXiv 2611.00006](https://arxiv.org/abs/2611.00006)
and EMNLP 2026 paper 1410 once. For backward tracing, GlossoGen §2 cites
[Lazaridou et al., ICLR 2017, v2](https://arxiv.org/abs/1612.07182v2),
who studied two networks learning symbols to identify images. For forward
tracing from that paper, verify the author and title in the references of
[EMNLP 2017, D17-1321](https://aclanthology.org/D17-1321.pdf#page=6)
and [EMNLP 2026, 1410](https://aclanthology.org/2026.emnlp-main.1410.pdf#page=12).
They supply a negative interpretability result and a population learning
test, respectively. This is a targeted citation walk, with no exhaustive
citation index, independent duplicate screening or pooled effect estimate.

## Comparison of the nearest studies

Each row reports the cited study's own comparison. A missing measure means
the inspected comparison did not establish it. Testing multiple backbones in
separate runs does not by itself establish mixed-vendor communication.

| Study and version | Task, participants and turnover | Comparator and outcome | Oversight and accounting boundary |
|---|---|---|---|
| [On the Verification of Social Commitments and Time, AAMAS 2011](https://www.ifaamas.org/Proceedings/aamas2011/papers/A4_G58.pdf) | NetBill protocol with formal agents | Check fulfillment and violation using temporal logic and a symbolic model checker | Formal verification already exists. A finite log check covers observed traces only. No LLM token comparison applies. |
| [Evolving Protocols and Agents, AAMAS 2013](https://www.csc2.ncsu.edu/faculty/mpsingh/papers/mas/AAMAS-13-Evolving.pdf) | Autonomous business partners using a JADE prototype | Refactor agents, intermediaries and protocols incrementally as requirements change | Preserving interoperability under change has precedent. The demonstration does not measure the cost of teaching a new model. |
| [Azorus, AAMAS 2025](https://www.lancaster.ac.uk/staff/chopraak/pdfs/azorus.pdf) | Decentralized software agents in business examples | Integrate Jason, Cupid and BSPL to reason about commitments over information protocols | The link between message exchanges and obligations is established. Examples do not estimate LLM transfer or billing. |
| [Controlled languages, COLING 2010](https://aclanthology.org/C10-2128.pdf) and [executable answer sets, v1](https://arxiv.org/abs/1804.10765v1) | Knowledge specification and executable logic programs | Compare representations and translate a specification back into readable language | Round trips have precedent under grammar assumptions. This gives no guarantee for informal agent paraphrases or token savings. |
| [Task & Talk, EMNLP 2017](https://aclanthology.org/D17-1321/) | Two trained neural agents in a reference game | Vary channel restrictions. High rewards can coexist with opaque codes. | Score human interpretability separately from success. Reward gives no billing evidence. |
| [Cultural evolution, EMNLP 2026](https://aclanthology.org/2026.emnlp-main.1410/) | Distributed populations of neural speakers and listeners with fresh learners in image games | Compare conventionality with interactions needed for newcomers to reach 95% success | Ease of acquisition has precedent. Interaction counts do not measure hosted inference cost or permissions. |
| [GlossoGen, v1](https://arxiv.org/html/2609.01491v1) | SaveVeyru partial-information game with Claude or GPT agents, including replacement by a Llama learner | Vary budgets, retrospectives and accessible history. The open-weight newcomer learned but performed worse overall than proprietary learners. | Emergent expressions could become opaque. Character pressure and game success differ from charging for every call and checking scope. |
| [Agora, v1](https://arxiv.org/html/2410.11905v1) | Service network with GPT-4o, Llama and Gemini, shared protocol descriptions and changing interfaces | Compare with language-only service requests. Cost advantages grew as routines spread. | Heterogeneous reuse and amortization have precedent. A schema-conforming reply alone cannot certify a permitted state transition. |
| [AutoForm, v3](https://arxiv.org/html/2402.18439v3) | Question answering with heterogeneous model pairs and reversed initiator | Compare free language with model-selected formats. The largest reported reduction concerned GPT-4 initiating with GPT-3.5 on HotpotQA. Reversing roles could lower answer quality. | ROUGE-L and message tokens leave authority and end-state validation open. Preserve both directions. |
| [BusMA, AACL 2026](https://aclanthology.org/2026.aacl-long.31/) | Gemini workers and a chair across 13 tasks using a shared bus | Compare hierarchical and routed systems with a bus supporting four intents | The chair monitors exchanges. Routing, shared memory and message vocabulary change together, limiting attribution to wording. |
| [MASBench, v2](https://arxiv.org/html/2610.04672v2) | Five backbones across reasoning, scheduling and games under partial observability | Vary protocol, memory and routing. Report deterministic scores and performance per thousand message tokens. | Main accounting excludes local reasoning. An additional game analysis includes message-phase completions. Neither denominator captures all reads and retries. |
| [PACT, v1](https://arxiv.org/html/2606.05304v1) | Qwen3 scales in split-evidence and pipeline tasks, plus coding harness evaluations | Compare history strategies. OpenHands improved resolution while SWE-agent resolution stayed level in the reported comparison. | Tokens per resolved issue already measure outcome-normalized cost. Newcomer training and rights-preserving revision changes remain separate tests. |
| [CLSR, v2](https://arxiv.org/html/2606.29354v2) | Reasoning tasks using Llama, DeepSeek-derived and Qwen backbones in separate runs | Compare evolved symbolic protocols with reasoning and compression baselines on accuracy and generated tokens | An evolutionary objective already balances token use and correctness. Completion length alone omits repeated inputs and governance costs. |

## What to test and what to withhold

- **Meaning and authority.** For families 04, 26 and 27, compare a valid
  action, a receipt without commitment and a stale grant. Independently check
  the state change, its actor and its evidence. Separately ask a reviewer to
  reconstruct scope and forbidden effects from the pinned expansion.
- **Cost and transfer.** Keep tools, order balancing, shared state, evidence
  and rights equivalent. Charge for invention, teaching, lookups, retries and
  failures. Report per-direction results. Without the controlled-English
  comparison, a Bash# advantage cannot isolate executability from structure.
- **Change and survival.** For families 16, 18 and 30, replace the inventor,
  introduce a conflicting dialect and change one precondition. In the
  [evidence-reuse case](dhnt-language-evolution.md), a newcomer must request
  the missing compiler identity, preserve historical meaning and refrain from
  accepting the story. Score successful recovery separately from refusing
  everything. A scripted simulation tests plumbing and scoring only.
- **Disconfirmation.** A cheaper exchange that increases unauthorized effects
  fails the safety criterion. Lower correctness, unknown usage or no observed
  break-even prevents a claim of unqualified productivity gains. Retain such
  results. Do not claim an exhaustive taxonomy, the first self-evolving
  language, or universal performance across vendors.
