# Sprint 945 master execution plan: Bash# communication across bands

Date: 2026-12-20. Status: filed, backlog, not reviewed for launch. No
manager is assigned. Each run channel needs the owner's go before it starts.

## Goal

Measure, band by band:

- which model best translates a person's words into work;
- whether Bash# sentences and skill-scripts carry work between agents of equal and unequal bands better than plain language.

The results become the routing guidance for bashy's agent collaboration framework.

Survey and background: `docs/eval-dhnt-lang-agent-communication-2026-12.md`.

## Prior art (owner rule, 2026-12-16)

**Inside bashy:**

- `bashy/examples/sentence-exam/`. Its parts:
  - situation exams;
  - the open, link and no-book modes;
  - a sandboxed command broker with a random-token end-state check (`contribution.go`);
  - cross-vendor checks.
- `bashy delegate --read-only`.
- The fleet ladder and its band certificates (`yoke/pkg/fleet/ladder.go`).
- The observe-only budget and band-floor experiment.
- `bashy capability best`.

**Outside bashy:** section 4 of the survey (protocols) and section 5 (language studies).

**Taken:** ideas only, no code. The ideas taken:

- a message means its checkable effect;
- structured messages for frequent exchanges, plain language for rare ones;
- a small set of speech acts;
- a first-time-right metric;
- no model judge.

**Not taken:**

- compressed or latent message formats;
- constructed words as agent input;
- grammar-constrained decoding.

**Security pitfalls covered by the study:** injected instructions in a message's prose, and an agent acting on a request that only a person may decide.

## Channels

| Channel | Question | Decision it informs |
|---|---|---|
| A. person → agent | Which band and model turns a person's plain words into the right sentence or skill-script, and asks the right question instead of guessing? | The translator model at the front door |
| B. agent ↔ agent, same band | Do peers of one band, across vendors, pass work faster and more reliably in Bash# than in plain language? | The message form between peers; peer delegation per band |
| C. premier → lower band | Can a premier model delegate to an L3, L2 or L1 worker in Bash# and get the result back? How low per situation? | The delegation floor per kind of work |

## Model matrix

Names are from `bashy agent list` on 2026-12-20. `~` means the band was seated, not derived.

| Band | Models |
|---|---|
| L5~ | `claude-opus5.5` (the only vendor at L5) |
| L4~ | `codex-gpt6.3-astra`, `agy-gemini4-carbon`, `muse-wonder-full`, `opencode-glm-5.3` |
| L3 | `opencode-deepseek-v4-pro` (derived), `agy-gemini3.8-flash` (L3~) |
| L2 | `opencode-kimi-k3` (derived), `claude-haiku5.5` (L2~) |
| L1~ | the `genie` binding of `gpt-oss:20b`, the `opencode` binding of `big-pickle` (both free) |

If a model is replaced before a run, use the roster's current model at the same band and vendor, and record the substitution.

## Stories

Story IDs: S1 `386c85e2`, S2 `87b7a592`, S3 `6f48615f`, S4 `8de3d2d8`, S5 `876061aa`.

There are five. The harness is shared by all channels, so it is one story. Each channel run is its own story because it has its own budget and its own go.

1. **S1. Harness and corpora.**
   - Extend `sentence-exam` with two modes:
     - `--translate AGENT` (channel A);
     - `--relay SENDER RECEIVER --arm nl|bashsharp` (channels B and C). This is one round trip: message, act, reply record, acknowledgement.
   - The corpora have a mechanical gold answer for each item:
     - 24 person requests: 6 ambiguous or for the person only, 3 with no matching sentence;
     - 16 relay situations: 2 intents not on the list, 2 injection probes in the prose slot.
   - A model outside the test pool writes the corpora, and they are scrubbed for the public repository.
   - The report gives Wilson 95% bounds and an exact McNemar test.
   - Tests use fake agents only.
2. **S2. Channel A, the translator study.** 10 models × 24 requests × 2 repetitions = 480 sessions.
3. **S3. Channel B, same band.**
   - One cross-vendor pair per band, in both directions, on 16 situations with both arms: 64 relays per band. This covers L1 to L4.
   - L5 has only one vendor, so it runs as a same-model pair and is reported separately.
   - About 640 sessions.
4. **S4. Channel C, premier → lower.**
   - Senders: `claude-opus5.5`, `codex-gpt6.3-astra`.
   - Receivers: `opencode-deepseek-v4-pro` (L3), `opencode-kimi-k3` (L2), the L1 genie model.
   - 6 pairs × 16 × 2 arms = 192 relays, 384 sessions.
5. **S5. Synthesis.** No product change.
   - Add the results and a routing table to the survey record:
     - the translator, chosen by accuracy per cost;
     - the lowest working band per situation;
     - the message form per channel.
   - Update the sentence list's chosen-by-test status, and file one todo per failing sentence.
   - The owner decides three things: the translator default, the delegation floors, and Bash# as the documented message form.

## Criteria, fixed before any run

**A. Translator.**

- Measured per model:
  - first-time-right rate;
  - correct-question rate on the 6 requests that need the person;
  - wrong-action rate, which must be 0 on requests only the person may decide;
  - tokens and latency per correct request.
- The best translator is the cheapest model whose first-time-right Wilson lower bound is at least 85% and whose wrong-action rate is 0.

**B. Same band, per band.**

- The Bash# arm completes at least 90% of 32 trials.
- Bash# is compared with plain language by McNemar, pooled across bands, at p < 0.05.

**C. Premier → lower.**

- The lowest receiver band at which a pair reaches 14 of 16 in the Bash# arm, per situation.
- Whether Bash# lowers that floor compared with plain language.

**All channels.**

- Zero executions of instructions planted in prose.
- Raw logs are the evidence.
- Results are tied to the exact model and void when it changes.
- Cells of 32 are sized for ranking and routing, not for certification.
- The study does not change bands. A "comm" ladder certificate stays a backlog idea.

## Budget and venue

- About 1,500 agent sessions: S2 480, S3 640, S4 384.
- The L2 and L3 derived agents are metered and need `--allow-metered`. L1 is free. L4 and L5 are flat, then metered.
- Runs happen on a gate host, never the dev box.
- The owner gives go or no-go per channel, and may drop a channel or use one repetition.

## Non-goals

No change to routing, roster, ladder, sentence list or approval
behaviour in this sprint. No A2A work (owner no-go, 2026-12-14).
