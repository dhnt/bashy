# dhnt-lang and agent communication: survey and study design (2026-12-20)

Status: survey record. Nothing here changes product behaviour. The study it
designs is Sprint 945 (`docs/sprint-945-master-execution-plan.md`), filed in
backlog; every run waits for the owner's go.

This record extends section 3 of `eval-dhnt-positioning-sota-2026-12.md`
and does not repeat it.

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
- **FIPA-ACL and KQML faded** for three reasons: nobody outside an agent could check what a message meant, they split into dialects, and nothing deployed them. The literature's answer is to define a message by the obligation it creates, checked against a log. A dhnt sentence already means a command plus the record it writes.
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

No published study tests a phrasebook like this across vendors. The nearest evidence supports the current design.

- **Examples beat grammar rules.** In MTOB (arXiv 2309.16575), learning from a grammar book left models below a human working from the same materials.
- **Code works better as the action than JSON or prose.** CodeAct (arXiv 2402.01030) found code actions up to 20% more successful across 17 models.
- **Structure saves tokens but breaks on the unforeseen.**
  - AutoForm (arXiv 2402.18439) reports up to 72.7% fewer tokens.
  - Fixed formats fail on intents nobody planned for (arXiv 2506.19676).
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
  - They do not work between vendors.
  - They defeat oversight by a person (arXiv 2507.11473).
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
| C. premier → lower band | How low can a premier model delegate in Bash# and still get the work back right, per kind of work? | The delegation floor per situation |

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
