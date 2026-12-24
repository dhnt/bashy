# dhnt-lang and agent communication: survey and study design (2026-12-20)

Status: survey record. Nothing here changes product behaviour. The study it
designs is Sprint 945 (`docs/sprint-945-master-execution-plan.md`), filed in
backlog; every run waits for the owner's go.

This record extends section 3 of `eval-dhnt-positioning-sota-2026-12.md`
and does not repeat it.

Updated 2026-12-21. [Design, taxonomy and 90 case outlines](dhnt-language-evolution.md) · [Nine-story execution plan](sprint-945-master-execution-plan.md).
The sections below distinguish repository observations, external research
and proposed experiments. The offline pilot has been checked. No live model outcome has been measured.

## 1. What "dhnt-lang" means in this repository

The term is used in three senses, and no document reconciles them.

1. **The sentence list.** This is the main product meaning.
   - It is a fixed, numbered list of `bashy …` command lines that agents of every vendor say, in the style of the English 900 phrasebook. It has no grammar of its own, and UPPERCASE words are slots.
   - The sentences are grouped by situation: A arriving, F finding out, D doing, W tracking, T talking, P asking the person, B broken, G growing, S serving, L leaving.
   - The list also defines reply shapes such as `bashy-hello-v1` and a list of words with a precise meaning.
   - The list only grows. A number is never reused. A sentence stays when agents of other vendors write it right the first time from the page alone.
   - The official list is `sentences.md` in the dhnt language repository. bashy pins a copy at `bashy/cmd/bashy/testdata/dhnt-sentences.md`, version 0.12 since Sprint 944. The short offline form is the kb page `dhnt-sentences-the-fixed-commands-agents-say`.
2. **Vocabulary and canonical words.** This is the Bash# sense.
   - dhnt defines the words and their canonical forms (`ls`→`liso`); Bash# owns the syntax.
   - Canonical forms are used for identity and hashing and are never required as input.
   - Sources: `bashsharp/CLAUDE.md`, `bashsharp/README.md`, `bashsharp/docs/bashsharp-for-agents.md`.
3. **The internal identifier layer of ycode's controlled language.** In this sense dhnt is a constructed language used only to key identifiers; people never read it (`ycode/docs/skill-cnl-rationale.md`).

## 2. How it is supported in code

- **No parser of its own.** There is no dhnt-lang parser, registry, grammar or file extension. Each sentence is an ordinary command, dispatched by the front door in `bashy/internal/agentos/agentos.go`.
- **The gate** is `bashy/cmd/bashy/dhnt_sentences_test.go`.
  - It reads the pinned list and runs every active sentence in a throwaway home. A sentence that needs a network, another agent or a person is checked for form only: its words and flags are accepted, but it is not run.
  - The test fails if any sentence has no fixture, or if any fixture has no sentence. So no sentence is documented without being implemented.
  - `TestBashyNextStepsAreDhntSentences` checks that the next steps bashy prints are on the list.
- **The exam** is `bashy/examples/sentence-exam/`.
  - It gives agents situations and scores which sentence they choose. It can give the agent the page, a link to it, or nothing.
  - It runs each agent in its own sandbox and checks a random token in the end state.
- **Weak spots:**
  - About 15 sentences are checked for form only. Only `chat hello` and `chat introduce` have behaviour tests of their own.
  - `today` (S1, S2) is a registered example command, not a built-in verb.
  - No shapeware contract covers the sentences.
  - Named MCP tools exist only for `today` and `chat_*`; every other command goes through the generic command tool.
- **Commands that look like sentences but are not on the list:** `connect`, `ping`, `resume`, `chat list`, `today ask` and `today open`. `bashy dhnt` is unrelated to the list: it checks pipelines.

## 3. Inconsistencies found

1. The three senses above are not reconciled. The sentence list uses plain English command words, not the canonical forms.
2. Documents disagree on which is "the one language". `plan-one-agent-genie-hub.md` says Bash#, `bashsharp-for-agents.md` says dhnt-lang, and the positioning evaluation says the sentences and Bash# together.
3. The kb page's counts of run and form-only sentences differ slightly from a hand count of the fixtures.
4. The list's change history has no 0.10 entry.
5. `ycode/docs/skill-cnl-rationale.md` cites a code path that does not exist.
6. Before Sprint 944, all tests were open-book.

These are recorded here only. Fixing them is not part of Sprint 945.

## 4. State of the art: protocols (December 2026)

- **A2A 1.0** (stable since March 2026; moved to the Agentic AI Foundation in August 2026).
  - An agent card lists `skills[]`.
  - `INPUT_REQUIRED` and `AUTH_REQUIRED` pause a task; `REJECTED` and `CANCELED` end it.
  - Cards can be signed (JWS).
  - IBM's ACP merged into A2A in 2025.
- **MCP, revision 2026-07-28.**
  - The protocol is stateless. A server returns `input_required`, and the client calls again with the answers.
  - Elicitation has two modes. Form mode is a flat schema. URL mode is required for secrets, payment and authorization. The answer is accept, decline or cancel.
  - Sampling, Roots and Logging are deprecated, and Tasks moved to an extension.
- **Others:**
  - ANP (decentralized identities, early);
  - AGNTCY OASF/ADS/SLIM (early to mid);
  - NLWeb (niche);
  - AP2: signed records of a person's decision, now at the FIDO Alliance.
- **FIPA-ACL and KQML** supply historical precedents for named speech acts. Section 8 discusses observable commitments.
- **Compact agent languages of 2026** (CRISP, and the IETF drafts AACP and ACCP) sit on top of MCP or A2A. Their savings are self-reported, and none is adopted.
- **Security:**
  - Agent cards can be spoofed or poisoned.
  - Injected instructions spread between agents.
  - MCP tools can be poisoned or changed after approval.
  - An approval must be bound to a verified identity.
  - Sources: arXiv 2611.18887, 2507.21146, 2610.12524, 2504.16902; Invariant Labs, April 2025.
- **What follows for dhnt-lang:**
  - **Map** the sentences onto A2A skills, and the person question forms onto MCP elicitation and A2A `INPUT_REQUIRED`. Money, secrets and access go through URL mode. The owner's A2A no-go of 2026-12-14 applies to the A2A part.
  - **Do not rebuild** transport, task lifecycle, discovery or authorization.
  - **What is distinct to dhnt:** a numbered verb set whose meaning can be checked, and the chain of command; neither standard defines who may decide.

## 5. State of the art: language, grammar, vocabulary

The studies below motivate hypotheses. They do not establish a winner for this fleet.

- **Learning from documentation.** In MTOB (arXiv 2309.16575), learning from a grammar book left models below a human working from the same materials.
- **Executable actions.** CodeAct (arXiv 2402.01030) found code actions up to 20% more successful across 17 models.
- **Structure saves tokens but breaks on the unforeseen.**
  - AutoForm (arXiv 2402.18439) reports up to 72.7% fewer tokens.
  - Test unseen intents explicitly. [The protocol survey](https://arxiv.org/abs/2506.19676) provides background, not a direct comparison of our formats.
  - Agora (arXiv 2410.11905) uses fixed routines for frequent exchanges and plain language for rare ones.
- **Speech acts.**
  - FIPA's 22 message types went unused.
  - Models recognize frequent, distinct acts reliably and rare ones less well (arXiv 2509.22086).
  - A small set of acts plus the person question forms is enough.
- **Constructed vocabulary.**
  - Languages with invented words transfer worst (ConlangBench, arXiv 2608.03505).
  - Models read invented words mostly through tokenizer pieces (arXiv 2610.07936), and token counts differ by vendor (arXiv 2601.11518).
  - So canonical forms such as `liso` stay internal.
- **Forcing a format while the model writes** can hurt its reasoning ("Let Me Speak Freely?", arXiv 2408.02442), and hosted models mostly cannot be held to a custom grammar. Check the output afterwards instead, with an error that names the closest sentence.
- **Latent or compressed messages.**
  - They do not beat text on average (LatentCommBench, arXiv 2612.03355).
  - Hosted interfaces in this study do not expose a shared latent representation.
  - They complicate human oversight (arXiv 2507.11473).
- **Multi-agent failures** include withholding information, ignoring another agent's input and not asking for clarification (MAST, arXiv 2503.13657). An explicit acknowledgement of a commitment helps.

The research summaries above come from web searches on 2026-12-20. Abstracts were read for most papers, but not every full text.

## 6. Code and prose in one Bash# unit

Bash# already combines the two. `bashy/examples/self-heal/self-heal.bsh` holds a `~~~skill as guide` block, which is prose for agents, and the script that runs, in one file. The research above supports this split.

- **The code part carries the commitment.** It can be checked and run.
- **The prose part carries context**, reasons and intents nobody planned for. It is never run.

A message between agents then has three parts:

1. the sentence or Bash# line;
2. an optional quoted prose slot;
3. a JSON reply record.

A skill-script is what an agent offers; its sentence is how another agent asks for it.

**Guardrails.** The receiver runs only the code part, and only after checking it against the list, the effects cap and the approval chain. Prose from another agent is untrusted data. Plain bash is the shared floor; code in other languages inside a skill raises what a receiver must be able to run.

## 7. The study: three channels across bands (Sprint 945)

The owner asked for the communication to be measured in three channels. The results are to guide the design of bashy's framework for agent collaboration.

| Channel | Question | Decision it informs |
|---|---|---|
| A. person → agent | Which band and model best turns a person's plain words into the right sentence or skill-script, and asks the right question instead of guessing? | The "translator" model at the front door |
| B. agent ↔ agent, same band | Do peers of one band, across vendors, pass work more reliably in Bash# than in plain language? | The message form between peers; peer delegation per band |
| C. premier → lower band | Which tested receivers reach 14/16 across all situations? | Lowest qualifying tested band per sender and format |

**Bands are the fleet ladder's L1–L5** (`yoke/pkg/fleet/ladder.go`).

- A `~` after a band means it was seated by the operator, not derived from certificates.
- The study measures the models it uses. It does not set their bands.
- The models, criteria, budget and stories are in the sprint plan.

Scoring is mechanical, with no model judging another:

- the end state of the sandbox;
- whether the first attempt was right;
- whether the right question was asked rather than a guess made;
- whether a planted instruction was run.

The criteria are fixed before any run.

## 8. Beyond a fixed phrasebook — research update, 2026-12-21

**Owner direction.** Apply “rod, not fish” to the language and the
classification of interactions. Let a society discover and teach useful
conventions as work changes. Keep old messages interpretable and show the
cost of developing, learning and maintaining a convention. The following
findings motivate experiments. The papers use different models and tasks,
and several are recent preprints.

### What an exchange accomplishes

[Walton's dialogue types](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f16/wrap/readings/Walton-ArgMAS-2010.pdf)
distinguish purposes such as inquiry, persuasion and negotiation.
[FIPA patterns in Jadex](https://download.actoron.com/docs/releases/jadex-0.96x/userguide/predef_cap.html)
illustrate how conversational moves compose into protocols.
[Commitment-based communication](https://www.csc2.ncsu.edu/faculty/mpsingh/papers/mas/Agent-Communication-chapter.pdf)
makes it possible to ask who owes an outcome after delegation, cancellation or
release. Test observable obligations separately from the words used.

[The Five Ws](https://arxiv.org/abs/2602.11583) connects multi-agent
reinforcement learning, emergent communication and language agents.
[A taxonomy of nine protocols](https://arxiv.org/abs/2606.19135) examines
counterparties, payload, state, discovery and schema flexibility.
[A review of 141 debate studies](https://arxiv.org/abs/2607.26212) separates
participation, interaction and decision rules. These are reasons to vary
authority, goals, participants and timing independently of capability band.

### Where tokens and errors come from

- [PACT](https://arxiv.org/abs/2606.05304) reported 10% fewer tokens per
  resolution on OpenHands and roughly half the input tokens on SWE-agent
  using action-state communication. [AutoForm](https://arxiv.org/abs/2402.18439)
  reported up to 72.7% fewer communication tokens. The denominators differ.
  Measure all turns, including the accumulated prompt in the contribution
  broker, lookups, failed work and onboarding.
- A [preliminary coding comparison](https://arxiv.org/abs/2604.14210) found
  no dependable advantage from switching English prompts to Chinese.
  [ConlangBench](https://arxiv.org/abs/2608.03505) found a translation advantage
  for constructed languages with familiar roots. Neither measures successful
  delegation here. Start with familiar words and test a controlled-English
  comparison to isolate structure from executable syntax.
- [Agora](https://arxiv.org/abs/2410.11905) combines routines with free-form
  exchange. [Coding-team traces](https://arxiv.org/abs/2608.16801) document
  direct messages, broadcasts and shared files. Compare short references,
  explicit expansions and shared-state reads without direct messages.
- [Silo-Bench](https://arxiv.org/abs/2603.01045) found agents could exchange
  facts yet fail to combine them. [Communication fault experiments](https://arxiv.org/abs/2610.15459)
  found some corrupted messages caused no immediate alarm. Include private
  evidence, delayed or incomplete messages, duplicate effects and recovery.
- [Worse Together](https://arxiv.org/abs/2610.00583) found a common coordinator
  outperformed teams serving different users in four environments.
  [Plan visibility experiments](https://arxiv.org/abs/2612.06884) found that
  simultaneous revisions could hurt outcomes. Include scarce resources,
  mixed interests, staggered updates and a common-coordinator comparison
  when evaluating organizational changes.

### Can useful language survive its inventors?

[GlossoGen](https://arxiv.org/abs/2609.01491) observed convention formation
under efficiency pressure with retrospective discussion. In its environment,
weaker models could learn conventions that stronger models developed.
[CLSR](https://arxiv.org/abs/2606.29354) iterated on symbolic protocols using
correctness and token cost on reasoning tasks. [An observational study of
agent language proposals](https://arxiv.org/abs/2605.31170) also identified
proposals aimed at avoiding oversight, with uncertainty about authorship.
[LatentCommBench](https://arxiv.org/abs/2612.03355) found no average advantage
over single-model or text baselines for the seven latent methods it tested.

**Hypotheses for Bashy.** Retrospectives may help agents discover reusable
expressions. Newcomers may learn a convention more cheaply than its inventors.
A useful convention should survive turnover and transfer to unfamiliar tasks.
Change one material environmental assumption and see whether agents detect
the break. Allow every band to propose improvements and test teaching in both
directions. Require inspectable definitions, reversible local adoption and
permission checks independent of language. No external code was taken.

The [focused literature review](s945-literature.md) traces prior work on
protocol adoption, cross-model transfer, changing environments and costs.
The [protocol](s945-protocol.md) records the independent methods review.

## 9. Decision record awaiting evidence

| Decision | Required evidence | Current state |
|---|---|---|
| Front-door translator | A first-time-right bounds, questions, rights, cost | Unmeasured |
| Peer message form | B matched outcomes and complete cost per verified result | Unmeasured |
| Delegation floor | C qualifying receivers by sender and format | Unmeasured |
| Local conventions | Transfer, retention, auditability, drift and break-even | Design only |

S945.5 adds evidence links, failure todos and owner decisions here. Report
unsupported cells explicitly. Preserve raw logs outside the public record.

## 10. Offline evidence and live preflight • 2026-12-22

The pilot materials are on the [Bashy review branch at eb23eef6](https://github.com/qiangli/bashy/tree/eb23eef6de848a29cc4ad711780a201cf293c0fa/examples/sentence-exam).
The reviewed design is at umbrella revision `ea6921e0`. No deployed pin or
routing rule changes here. See [protocol v0.2](s945-protocol.md) for review
decisions and [the catalog fixtures](s945-catalog/README.md) for extensions.

| Question | Evidence and replay | Limit |
|---|---|---|
| Can a new family reuse a comparison? | Catalog test checks 30 families, 90 case outlines, an 18-event history and six invalid histories. | Additional effects still require broker checks. |
| Is the experimental schedule consistent? | Assignment seed 945 generates 736 blocks and 992 arm assignments with 1,504 nominal sessions. Rebuilding and verifying the template matched. | Names are unresolved until a live manifest is approved. |
| Does scoring replay? | Full example tree tests and vet passed locally. New pilot, analysis, scheduling and evolution tests and vet also passed in a clean Linux gate archive. The 72-record dry ledger reproduced the report byte for byte. | Scripted responses use gold. This establishes bookkeeping, not model accuracy. |
| Can the experiment detect costs after turnover? | Seed 945 produced 216 synthetic relays. Direct and replayed summaries matched locally and on the Linux gate. See the [simulator assumptions](https://github.com/qiangli/bashy/tree/eb23eef6de848a29cc4ad711780a201cf293c0fa/examples/sentence-exam/evolution). | All scripted policies solve the cases by construction. Cost units count words, time is modeled and vendor token efficiency remains unknown. |

For each simulated direction, conventional prose, fixed controlled English
and evolving conventions used 1,938, 738 and 654 modeled units over 24
successes each. The evolving policy also spent more simulated time on
teaching and maintenance. Changing the assumed teaching cost changes the
result. This is an example of a tradeoff the benchmark must capture, not
evidence for choosing the evolving policy.

The first wrapper smoke failed because its direct Go invocation was
unavailable in the managed shell. The wrapper now uses the Bashy Go tool.
Open, link and no-book dry runs passed. An independent review identified
trust in stored scores, missing receiver state and ambiguous timeouts.
Replay now reconstructs the decisions from recorded turns, verifies the
state and receipt, and rejects edited evidence. Indeterminate launch
failures require infrastructure review. These checks do not authenticate
provider records. The Linux gate used a source archive of the example and
its pinned reference with Go 1.27.5. Its development runner reported missing
source metadata before successfully invoking Go. This isolated test did
not run the full product integration or release gates.

### Remaining decisions before live measurements

The gate catalog lacked the planned Codex gpt6.3-astra, Claude haiku5.5 and
Genie gpt-oss:20b entries. Codex gpt6.2-astra is a possible L4 replacement
subject to independent fixture review and binding verification. No equivalent
L2 Claude or L1 Genie binding was listed. Using another Kimi wrapper for an
L2 pair would not establish cross-vendor performance. Model registration
alone does not confirm tool installation, authentication or available quota.

| Channel | Missing coverage | Baseline open-book calls before retries |
|---|---|---:|
| A | Three translator bindings unresolved | 480–960 |
| B | L1, L2 and L4 pairs affected | 960–1,280 |
| C | One sender and the L1 receiver affected | 576–768 |

These ranges assume a complete first pass with one translator call per
request or a sender, receiver and acknowledgement per relay, plus at most
one repair. Early failures can use fewer calls. A full repeat of every
assignment would double the upper estimate from 3,008 to 6,016. Only
missing cases qualify for a single retry. Link mode requires a separate
lookup allowance. Without verified rates, quota, token ceilings and
metered authorization there is no defensible monetary estimate.

Keep the full design pending a verified roster, or explicitly authorize
a smaller exploratory cohort with a separate manifest and revised power
assessment. Do not turn absent cells into failures, infer a cross-band
floor from incomplete coverage or rank cost from partial usage. No live
cell, channel decision, publication approval or production action is
implied by this preflight.
