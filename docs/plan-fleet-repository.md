# Plan: the fleet catalog in its own repository, with every common agent tool

Created 2026-12-28 at the owner's request; started 2026-12-29 (see the owner's
decisions at the end). The board holds the live state.

## Goal

Bashy runs every agent tool that Orca, Herdr, Paseo and T3 Code run between
them, and more (owner, 2026-12-28). To get there and stay there, the catalog is
developed in `dhnt/fleet`; bashy pins one commit of it, and a new model, agent
or simple tool reaches a computer without a new build of bashy.

## The tools to cover

Read on 2026-12-28 from the public pages of the four projects and from the ACP
registry, which T3 Code offers in full. Same tool, different name: counted once.

| | Count | Tools |
|---|---|---|
| Listed in all | 69 | |
| Active in our catalog | 10 | agy, claude, codex, copilot, dsh, grok, kimi, muse, opencode, zcode |
| In our catalog but retired on 2026-10-09 | 6 | aider, cline, gemini, goose, hermes, openclaw |
| Missing, first wave: in three or more lists | 15 | amp, auggie, autohand, codebuddy-code, cursor, devin, droid, kilo, kiro, minimax-code, mistral-vibe, omp, pi, qoder, qwen-code |
| Missing, second wave | 38 | ante, bob, charm (crush), codebuff, codewhale, command-code, continue, cortex-code, corust-agent, crow-cli, deepagents, dimcode, dirac, fast-agent, freebuff, fx, gitlab-duo, gjc, glm-acp-agent, harn, hoplite, junie, kimchi, letta, maki, mastracode, mimo, minion-code, nova, openclaude, poolside, prime-agent, reasonix, rovo-dev, sigit, stakpak, traecli, vtcode |

33 of the 53 missing tools are in the ACP registry. ACP (Agent Client Protocol)
is one common way to talk to an agent tool, so one good ACP path covers most of
them with data alone.

## The gap

- The definitions are YAML in yoke (`pkg/fleet/baseline/`), compiled into bashy.
  Each addition needs a yoke commit, new pins and a build.
- Bashy already reads definitions from outside: `BASHY_TOOLS_PATH`,
  `BASHY_MODELS_PATH`, `BASHY_AGENTS_PATH`. On 2026-12-28 an installed bashy
  resolved and verified a made-up tool, model and agent that way with no build.
  Background services may not inherit those variables, and nothing downloads,
  pins or checks such a folder.
- Of 90 commits to these definitions since 2026-10-01, 45 also changed Go code
  outside the tests. Data alone therefore covers part of the work, not all.
- The ACP path exists (`pkg/agentlaunch/rung.go`, `pkg/acp`), but only runs with
  `BASHY_ACP=1`, for all tools at once. Without it a tool that has only an ACP
  command has nothing to run. The path also cannot choose the model.

## Scope

| Moves to `dhnt/fleet` | Stays in yoke |
|---|---|
| `tools/`, `models/`, `agents/`, `plans/`, `seed-bands.txt` | all Go code: catalog, overlays, launch, install, sync |
| the checks on that data | `services/`, `adapters/`, `infra/`, `rosters/`, `optional/` |

Not in this sprint: moving Go code, turning vendor cases in Go into data,
finding new models automatically, the price table in Go, moving tools that work today to ACP, any change to the hosted service.

## Two phases (owner, 2026-12-28)

| Phase | Stories | When |
|---|---|---|
| 1. Refactor | 1 to 4 | Sprint 998 |
| 2. More tools | 5 and 6 | later sprints; one backlog item until then |

## Phase 1: refactor

### 1. Split the data out; nothing changes for the user

1. Create the public repository with the four folders, their licence notes and
   one small Go file that embeds them. It never imports yoke.
2. In yoke, `baselineSources` (`pkg/fleet/catalog_extension.go`) reads those
   four nouns from the new module and the others as before. A file system
   injected by a test keeps its `baseline/` layout.
3. Tests that check the live catalog run in `dhnt/fleet` against a pinned yoke.
   Tests of the code in yoke use fixed test data. Known readers of the old
   path: `pkg/broker/zero_passthrough_test.go`, `pkg/meet/roster_test.go`.
4. In bashy: the pins in every `go.mod` that names yoke, and the path in
   `scripts/check-seed-bands.sh`. No other source change is expected.
5. Bump the pins of outpost and ycode. Mount the repository in the umbrella:
   `.gitmodules`, `go.work`, `script/sync.sh`, the layout table.

Done when:
- `bashy tool|model|agent list --all --json` and the dry-run launch of every
  active agent are the same before and after, by name and value.
- The unit tests of yoke, bashy, outpost and ycode that were green stay green.
- `bashy mod drift` is clean, and each module builds with `GOWORK=off`.

### 2. Take a newer catalog without a build

`bashy fleet update COMMIT` downloads that commit, checks it and makes it
active. `bashy fleet status` shows the built-in and the downloaded version and
which one is used. `bashy fleet update --undo` returns to the one before.

- Code goes in yoke (`pkg/fleet/catalog_update.go`); bashy registers it in its
  two `fleet` entry points (`internal/agentos/fleet_verbs.go`, `yoke/fleet`).
- Download: start from `gomod.ModuleDir`, which resolves a Go module version.
  Reuse it if the checksum check holds; write no second downloader.
- Place: `~/.bashy/fleet/catalog/`, switched in one step after all checks pass.
- Order: built-in or **downloaded**, shared, cloud, local. The download is a
  complete commit and stands in for the built-in entries; the two are never
  mixed. Entries are retired, not deleted, so nothing gets lost by this.
- The catalog names its format in the file `SCHEMA` (none means 1); yoke holds
  the newest it reads (`CatalogSchema`).
- A bashy built from a local catalog folder has no built-in version to compare,
  so it always uses that folder.

One test for each rule:

| Rule | Why |
|---|---|
| Only an exact commit is accepted, never a branch | a tool file holds commands and download addresses, so this is a code update |
| A failed checksum or an unreadable file changes nothing and ends with an error that names the fix | no half-installed catalog |
| A catalog with a newer schema number is refused | today an unknown field is ignored without a word, so a tool could start wrongly |
| A download older than the built-in catalog is not used, and `status` says so | an old download must not hide new entries after an upgrade |
| `BASHY_FLEET_SEEDS=off` and a local override work as before | existing behaviour |
| A background service sees the same catalog as the terminal | the variables could not do this |

Done when, with one unchanged bashy binary, a commit that adds a model and an
agent is installed, the agent answers a real prompt, and undo removes it. The
agent-identity judge passes, because the front door changes.

### 3. ACP outside, adapters inside

ACP is the official interface to our agents; a tool that does not speak it is
reached through an adapter inside bashy (owner, 2026-12-29). Read in the code
on 2026-12-29, most of this exists:

| Part | State |
|---|---|
| Outside: `bashy acp --agent NAME` serves an agent to any ACP client | exists; drives the agent over its normal launch |
| The ACP path in the one session type that chat, meet and the foreman share | exists (`pkg/chat/acp.go`), switched off for all tools unless `BASHY_ACP=1` |
| A tool that has only an ACP command | cannot run unless `BASHY_ACP=1` is set, and `bashy acp` switches that off |
| Choosing the model over ACP | not possible |

Which of our tools speak ACP, read on 2026-12-29 from the ACP registry (46
agents) and from the installed programs:

| Tool | ACP | Today in our catalog | Needed |
|---|---|---|---|
| dsh, kimi, opencode, ycode | own command | declared | prove it |
| agy | `agy acp`, present in our pinned 1.6.0 | missing | declare, prove |
| copilot | `copilot --acp` | missing | declare, prove |
| grok | `grok agent stdio` | missing | nothing in this sprint (proprietary, not in use here) |
| muse | `muse acp` in the registry's 1.5.5; not in our pinned 1.4.4 | missing | newer version first |
| claude, codex | through the registry's bridges | declared, older versions than the registry | renew the pin, prove |
| zcode | none; it has its own app-server protocol | missing | open source (Apache-2.0): a bridge, or a change offered to the project |
| zero-ycode | not applicable: a one-shot benchmark baseline with no session | nothing |

Measured on 2026-12-29 with an empty home and no prompt:

- claude: bridge 0.120.1 runs with bashy's own pinned program
  (`CLAUDE_CODE_EXECUTABLE`) and offers model, effort and mode in the session.
  The registry now lists a ready-made program with checksums, so bashy can
  install it like any other pinned tool. Today the catalog expects a person to
  run `npm i -g`; that goes away.
- codex: bridge 2.18.0 runs with bashy's own pinned program (`CODEX_PATH`) and
  asks for a login before it opens a session. It is an npm package only.
- kimi and copilot have no agent in the catalog, so they come last.

Proved live on 2026-12-29, each with two turns and a correction in the middle of
a running command, on the exact model:

| Tool | Agent | Result |
|---|---|---|
| claude | claude-sonnet5.6 | pass, through the bridge bashy installs |
| codex | codex-gpt6-luna | pass, through the bridge bashy installs |
| agy | agy-gemini4-neon | pass |
| opencode | opencode-free | pass |
| muse | muse-spark1.3 | pass with the new pin 1.5.5; telemetry and Contributor mode are off |
| ycode | ycode with kimi-k2.7-code | pass, with two repairs in ycode |
| dsh | dsh with kimi-k2.7-code | pass; before the repair its ACP mode ignored the chosen model and asked DeepSeek with the other provider's key |
| kimi | kimi with kimi-k2.7-code | pass; its one-shot command in the catalog could not run and is repaired |
| copilot | copilot with kimi-k2.7-code | pass with a model of one's own; not tried with a GitHub login |
| zcode | zcode with kimi-k2.7-code | see below |

GLM was not a fault of the tools: the plan's weekly limit was used up, and the
tools retried in silence. ycode now stops at once with the vendor's words.

zcode had ACP until spring 2026 and dropped it for a protocol of its own desktop
app; its newest source (2026-12-07) has none. Orca, Paseo, herdr and t3code were
checked too: only Orca knows zcode, through its terminal. So bashy speaks ACP for
it (`acp_turns` in the catalog): one zcode command per turn, going on with the
same session.

Two gaps were found and closed on the way. A message sent during a turn was
refused; it now stops the turn and is delivered next in the same session. An ACP
session could not be reached by `chat steer`, `chat interrupt` or meet; it now
has the usual control socket behind the usual check.

**Goal (owner, 2026-12-29): every tool speaks ACP to bashy, so chat, meet and
supervise need one way to talk to an agent.** Order: tools with their own ACP
command, then the bridges, then the rest. Where an open-source tool lacks
something we need, we offer the change to its project; each such pull request
is shown to the owner before it is sent.

**Proprietary tools (owner, 2026-12-29): skipped unless really popular.** For the
tools we have: claude and copilot are popular; agy and muse have members on our
team, so they stay. grok has no active agent here: its entry stays as it is and
gets no work in this sprint. We build no bridge for a proprietary tool.

To do. Data in `dhnt/fleet`, code in yoke:

- The switch is per tool, in the catalog, not one for all. A tool moves to ACP
  only after its proof. `BASHY_ACP` stays as an override, on and off, so a tool
  can go back without a build.
- A tool with an ACP command and no other launch command always uses ACP, also
  behind `bashy acp`.
- The model is set through the session when the tool offers it. A tool that
  would silently run another model than its agent names stays on its old path.
- What a tool needs is data where possible; a branch in Go on the name of a tool
  is replaced by data when this story touches it.

Proof for a tool, with a real prompt: the answer arrives, the end of the turn
is the tool's own report, a second turn and a correction in mid-turn arrive, a
permission request reaches the approval queue, stop works, a missing login is
reported clearly, usage is still counted, and the model is the one named.

Done when each supported tool runs on ACP in chat, meet and supervise, or is
listed by name with what is missing; and when a stand-in tool that speaks only
ACP, defined by data alone, passes the same proof in the tests.

### 4. Automatic update, for those who switch it on

The default stays: a newer catalog is taken only when someone asks. A person
can switch on automatic update (owner, 2026-12-29): bashy evolves by itself
where its owner allows it.

- `bashy fleet update --auto on|off`; off by default. `bashy fleet status`
  shows the setting, the last check and its result.
- It uses the scheduler bashy has and the same steps as story 2: exact version,
  checksum, schema check, switch in one step, undo.
- It follows released versions of `dhnt/fleet` only, never the newest commit. A
  version is released after the checks pass and a review.
- `--undo` also switches automatic update off, or the next run would bring the
  bad version back.
- Each change is reported once, with what was added, changed or retired. A
  failed update changes nothing and is reported too.

Done when, against a stand-in source, a released version arrives without a
command, an unreleased commit and a damaged one do not, undo stays undone, and
with the default setting nothing is ever contacted.

## Phase 2: more tools (later sprints)

Phase 1 builds the rod and moves every tool we support today onto it (story 3;
owner, 2026-12-29). The tools we do not support yet come in later sprints, likely offered to other agents through sprint bidding (Sprint
920; owner, 2026-12-29). That needs its own planning first: how the work is cut
per tool, what a bidder must prove, and who accepts it. The two stories below
are the content, not yet that plan.

Proprietary tools are skipped unless really popular (owner, 2026-12-29). The two
lists below are cut by that rule first, with the licence read at the source;
what is skipped is recorded with the reason.

### 5. First wave: 15 missing tools, and four back from retirement

Add the 15 tools of the first wave. Bring back cline, gemini, goose and hermes,
which are in two or more lists. A small Go program in `dhnt/fleet` turns an ACP
registry entry into a draft; a person or agent reviews every draft.

Each tool carries a state, and `bashy tool list` shows it:

| State | Proof |
|---|---|
| listed | the definition passes the checks; the program installs and shows its version |
| works | it also answered a real prompt, was stopped, and its login check is right |

No tool is called working without that proof. A tool that needs a paid account
stays "listed" until the owner provides one. Downloads come from the maker with
a pinned version and checksum; nothing is copied into our repositories.

Done when all 19 are at least "listed", and every one with a free or already
available login is "works".

### 6. Second wave: the other 38, aider and openclaw

The same, in batches. A tool that is gone, has unclear terms or cannot run
without a window is recorded with the reason and left out.

Done when each of the 69 tools is "works", "listed" or left out with a reason,
and a check in `dhnt/fleet` compares our list with the ACP registry each week
and files what is new.

## Rules for the catalog

- An old entry gets `retired:`; its file is not deleted. A deleted file would
  bring the built-in copy back.
- The schema number goes up only when an older bashy would start a tool wrongly.
- A tool that needs a new output format, login or terminal behaviour still
  needs yoke first, then the catalog entry.
- A tool may be in the catalog without an agent. An agent is added only for a
  model we know, so the rule on the least band of shipped agents stays.

## Prior art

Inside: the asset rings already merge several sources; `sync` fetches an
organization catalog; `dhnt/appstore` is a data repository with a small Go
module; managed tools already carry pinned versions and checksums.

Outside (licences read from the GitHub record on 2026-12-28):

| Project | Licence | Taken | Not taken |
|---|---|---|---|
| aqua-registry | MIT | tool definitions apart from the program; checksums | its format |
| models.dev | MIT | nothing now; a possible source for model facts later | a dependency on it |
| ACP registry | Apache-2.0 | facts for drafts: name, version, download, command | following it without review |
| Orca, T3 Code | MIT | the list of tools | code |
| Herdr, Paseo | Apache-2.0 | the list of tools | code |
| LiteLLM | not stated clearly | nothing | its data, until the licence is read |

Known danger: a changed registry can run commands on every computer that
follows it. Hence exact versions, a checksum, and automatic update only where
the owner of the computer switched it on.

## Order and rc.64

Phase 1 ships in v1.0.0-rc.64 (owner, 2026-12-28). It is accepted before the
scope of that release is frozen, so the release tests cover it
(`docs/plan-release-rc64.md`). Phase 2 is not in rc.64.

Story 1 is first. Stories 2 and 3 are independent after it; story 4 follows 2.
A reviewer on another model. In phase 2, story 5 needs stories 1 and 3, and
story 6 follows 5.

## Risks and the way back

| Risk | Answer |
|---|---|
| An entry changes in the move | the before-and-after comparison of story 1 |
| Other agents change the same YAML meanwhile | claim yoke, announce it, move and delete in one short window |
| Pins disagree among the modules of bashy | move all of them together; `bashy mod drift` |

Story 1 is undone by reverting the yoke commit and its pins; the old files stay
in history. Story 2 is undone with `--undo`, or by removing the folder.

## The owner's decisions, 2026-12-29

1. Start the sprint: yes. Create the public repository `dhnt/fleet`: yes.
2. ACP: yes, as the outside interface, with adapters inside for tools that do
   not speak it.
3. A newer catalog on request is the default; automatic update is a supported
   setting.
4. Manager and builder: the author of this plan. Supervisor: Rilke.

## Still needs the owner's yes

1. Phase 2: bringing back the retired tools, because they were taken out of the 1.0 list
   on purpose.
2. Phase 2: any paid account needed to prove a tool.
