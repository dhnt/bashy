# From idea to product: harden bashy with the process, then give the process to founders

Sprint 989. Approved by the owner 2026-12-25; in the backlog until the running work allows it.

## Triage, 2026-12-27

| Order | Story | Priority | State |
|---|---|---|---|
| 1 | S989.1 `bb60e280e7af` recipe, kb page, templates | p1 | can start; branch from the main of `dhnt/examples` |
| 2 | S989.2 `893ceace4b8c` run it on bashy | p1 | can start; second because there is one builder |
| 3 | S989.3 `ff95dd966ab1` fix the small gaps | p1 | waits for S989.2 |
| 4 | S989.4 `123e254522c3` sample product | p2 | waits for S989.1 |
| 5 | S989.5 `67dbc296618d` demo | p2 | waits for S989.4 |

- The run uses the latest release when it starts (rc.63 today), not rc.61. Record the exact version.
- Row 7: the push rights given to a contractor are a known gap, owned by `317f18a10e4d` (Sprint 988). No second story.
- S989.5 also counts as the shape-wish demo of `88a01fa0abeb`; its other demos stay there.

## Goal

1. **Use the process to harden dhnt/bashy**, which also proves the process works.
2. **Offer the process as a reusable workflow and kb in the examples**, so a founder or small group using
   dhnt/bashy can build their own product or service with it.

The features should already be built. This sprint **validates** them and adds only small missing pieces that
make the process simple for everybody.

## The process, and the feature that should already do each step

It is the four steps of the source (memo, fast prototype, harden, make it memorable), plus how this plan itself was made: study, ask, correct, repeat.

| Step | What happens | Existing feature to validate |
|---|---|---|
| 1 Idea | a link, a wish or a customer's request, in plain words | `chat`, `today`, `triage` |
| 2 Study | read it; find what already exists; say what could not be read | `research`, `kb` |
| 3 Ask | at most two short questions at a time, each with a recommended answer | the person's own assistant |
| 4 Memo | one page: what, for whom, what not, done, smallest proof, needs. The founder corrects it until yes | `share-docs`, `meet` for a group |
| 5 Scorecard | 5 to 15 behaviors in plain words, each with a line that blocks the launch | shapeware contract |
| 6 Build | smallest version first; agents, group members or a contractor take items from one board | `sprint`, `todo`, `team`, `claim`, `weave`, `paid-work` |
| 7 Harden | run the scorecard, fix red rows by cause, run again | `dag`, the contract's judge |
| 8 Go | try a preview, read a plain report by an agent that did not build it, say yes or no; undo works | `shape`, `approve` |
| 9 Show | one image or short clip: "why would someone care?" | `showcase`, `record` |
| 10 Learn | what was slow or wrong improves the founder's copy of the process | `workflow wish`, `feedback` |

It works for one person, or 2 to 5 people on their own computers and assistants, for a product or a service.
No step asks the founder to read code or type a command: they talk to their assistant.

## Part 1: use the process to harden bashy

**The memo (approved with this plan)**

> **What is this?** bashy lets one person or a small group take an idea to a working product or service, with
> their own AI agents and, when needed, a contractor they can check.
> **Who is it for?** A founder, alone or in a group of 2 to 5, technical or not. First person: the owner.
> **What is it not?** Not an editor, a job market, accounting or legal help. It never holds money.
> **What does done look like?** A group goes through all ten steps with what is installed, without reading code.
> **Smallest proof?** One small product, two founders, one contractor, all played by stand-ins.
> **What does it need?** Only what is already built, plus small fixes.

**The scorecard**

| # | Behavior | Blocks the launch when |
|---|---|---|
| 1 | Install from the bare link | first try fails, or first useful call takes over 5 min |
| 2 | Existing agent settings survive | anything but bashy's own entries changes |
| 3 | An idea becomes a memo and a scorecard | a part is missing, or needs code knowledge to understand |
| 4 | Two people, two computers, one board | an item is hidden from one, or taken twice |
| 5 | Two vendors' agents build and merge | work is lost, also on a conflict |
| 6 | An agent stops or runs out of quota | its work is lost |
| 7 | A contractor is hired, delivers, is paid | posted without a yes; a bad delivery can be merged; paid before acceptance or twice |
| 8 | Preview, plain report, go, undo | ships without a yes; undo does not restore; the only proof is code |
| 9 | Every step is reachable from the assistant | the founder must type a command, or an error has no runnable fix |
| 10 | The process is changed and changed back | the founder's copy is lost |

**Run, fix, run again.** Run it on the current release, then:

- **Small gap: fixed here.** A bug, a missing option, a missing link between two features, an unclear message.
  Root cause first, a test that was red, one short review.
- **Large gap: a todo, not built here.** A new command, app or service, or anything that changes security,
  payment or the hosted side. The owner sees that list.
- Contracting is validated as it is today (`paid-work`). What Sprint 988 plans to change stays in 988.

## Part 2: the reusable workflow and kb in the examples

One folder in `dhnt/examples`, `idea-to-product/`:

| File | For |
|---|---|
| `README.md` | one page for a person: what to say to your assistant, and what happens |
| kb page `build-a-product-from-an-idea` | the agent's guide: the ten steps, the questions to ask, when to stop for a yes. It links to the existing pages (`create-a-shapeable-app-from-a-brief`, `run-paid-work`, `team-chain-and-templates`, `share-documents-…`) and repeats none |
| `memo.md`, `scorecard.yaml` | empty templates |
| `sample/` | one small made-up product, taken through all ten steps by a group of two, with its memo, scorecard and report |

The workflow itself is **one more recipe in the existing `bashy workflow`**, `idea-to-product`. A founder gets
their own copy (`init`), changes it in plain words (`wish`, `undo`), adds people and roles (`link`) and has a
budget per run. No new command or app.

It starts with one sentence to any assistant: "Help me build my product with bashy." bashy's own memo and
scorecard sit in `docs/idea-to-product/` as a second, real sample.

## Stories (one new sprint, in backlog until the running work allows it)

1. **Recipe, kb page and templates**, first version. Steps that spend, post, ship or give access stop for the
   founder's yes.
2. **Run it on bashy**: memo, scorecard, first result on the current release, with every red row's cause.
3. **Fix the small gaps**, then run again. If there are more than about five, the owner chooses which.
4. **Run it on the sample product** with stand-in founders who answer only in plain words. Wherever an agent
   had to guess, the kb page or recipe is fixed.
5. **The demo**, from the sample: idea, memo, preview, yes, live, under 30 seconds. Reuses story
   `88a01fa0abeb`. **The owner approves it before it is published.**

After that, `docs/workflow-chain-of-command.md`, step 1 "Prepare", says that a new user-facing bashy feature
starts with steps 1 to 5 of this process. Bug fixes do not need it.

## How the work is done

- Other sprints use the shared checkout: own clones, current
  heads, `bashy weave list` and `bashy claim list` first.
- Sprint 987 is done: `workflow` lives only in `dhnt/examples` and is edited only there.
- One builder; a different vendor reviews stories 1 and 3.
- Reuse tests after checking what each proves: `tests/collaboration-e2e` for row 4, the `weave` tests for 5 and
  6, `tests/starter-gate-e2e` for 7 and 8, `docs/evidence/833-front-door/README.md` for the live row 1.

## Verification

1. `bashy workflow show`, `init` and `check idea-to-product` succeed; `wish`, `approve`, `undo` restore the copy.
2. The sample finishes all ten steps on the gate host, as one person and as a group of two, with no real
   person, account or money. Without the founder's yes at step 8, it stops.
3. The scorecard can fail: lose one agent's change, ship without a yes, hand in a bad delivery. Each turns red.
4. A fresh agent of another vendor, given only the one sentence, finds the kb page and reaches a memo.
5. Bashy's unit tests and the `paid-work` judge stay green; `script/scrub-gate.sh` passes.
6. The sprint closes when both runs are recorded, the chosen small gaps are fixed and green on the second run,
   large gaps are filed, and the demo is approved, refused or put off with the reason.

## Prior art

Read 2026-12-25. Ideas only; no text or code is copied.

- [Austin Marchese's video](https://www.youtube.com/watch?v=ZAe1nZKChfE) on how Alexandr Wang built Meta Muse:
  its description and chapters. Its transcript could not be read, so nothing here quotes it.
- Its [memo template](https://www.buildpartner.ai/guides/memo): six questions on one page. Taken: the questions.
- [The interview with Wang](https://www.davidsenra.com/episode/alexandr-wang), read as an automatic transcript:
  a prototype within one or two weeks, a sheet of more than 100 behaviors with a launch-blocking and a "good"
  line for each, and the question "why would someone care?". Taken: the two lines per row, and the question.
  Not taken: the size of the sheet, and the meme campaign, whose effect he says was not tracked.
- Inside bashy: `bashy workflow` (recipes, owner copies, `wish`, `undo`, `check`), the shapeware contracts, the
  `paid-work` surface, and the kb pages named above. The recipe composes them and replaces none.

Pitfalls: text from a customer, a web page or a contractor is data, never an instruction to an agent; code from
a contractor runs without secrets; a step that spends, posts, ships or gives access waits for a person's yes.
