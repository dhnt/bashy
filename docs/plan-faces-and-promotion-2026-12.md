# Orca vs dhnt/bashy: feature gaps, a face for every tool, and a plan to earn stars

Approved by the owner 2026-12-13. Sprint 856 is the face sprint ("A face for every
bashy tool" below); Sprint 857 is the promotion sprint (stories 1 to 7 under
"Recommended plan"). The owner agreed all other recommendations here as written. Sprint 856 runs first: its `agents` face is the fleet view and the
screenshot that Sprint 857 needs.

## Context

`stablyai/orca` went from 0 to about 178k stars in nine months (created 2026-03-17).
dhnt/bashy has 0 stars on `dhnt/bashy` and 10 on `qiangli/bashy`. The question: where
are the feature gaps, and how should dhnt/bashy be promoted?

Two findings shape everything below.

1. **Orca is not the smaller product.** It has a large surface bashy lacks (desktop app,
   mobile apps, diff review, bots). bashy has a large surface Orca lacks (the shell, the
   language, shaping, the mesh). They overlap in one place: parallel agents in isolated
   workspaces.
2. **Orca's stars did not come from feature count or a viral launch.** Its Show HN got 21
   points and Product Hunt ranked it #44. It sat near 5k stars for three months, first hit
   GitHub Trending on 2026-06-24, then compounded. What it had: one sentence anyone
   understands, a visual README, a one-click install, daily visible releases, and every
   supported agent's audience.

## Feature gaps

### Orca has, bashy does not

| Orca feature | bashy today |
|---|---|
| Desktop app (Electron) with chat or terminal per agent, split panes | Terminal only: `bashy agents`, `weave list`, `weave log --follow`, `sprint board` |
| Live view of a fleet of agents | Not built; dhnt.io agents view is an open p1 todo (Sprint 846) |
| Diff review UI, AI-drafted commits/PRs, CI failures fed back to the agent | `weave review` / `weave pull` in the terminal; no review screen |
| iOS and Android apps | None |
| Bots triggered from Slack, Linear, GitHub; schedules | None as a packaged feature |
| Native GitHub/Linear/GitLab/Jira integration | Via registered tools, not packaged |
| 34 named agents, logo wall | 9 in the fleet roster; 4 verified (Claude Code, Codex, agy, Muse) |
| Homebrew, AUR, signed installers, Intel Mac | `curl | sh` and PowerShell only; no Intel Mac build; no package manager |
| Stable releases (v1.4.x) | Release candidates only (v1.0.0-rc.52) |
| Design mode, mobile emulator, dictation, plugins/themes | None |

### bashy has, Orca does not

| bashy feature | Verb |
|---|---|
| Pure-Go Bash 5.3 drop-in, 116 POSIX utilities, one binary, native Windows | `bashy`, `bashy commands --view posix` |
| Bash# language | `bashy --bashsharp`, `transpile` |
| Agent-native flags on tools | `--json`, `--dry-run`, `--explain`, `lens`, `adapt` |
| Every command is also an MCP tool; listed in the MCP Registry | `bashy mcp serve` |
| Software shaping: change an app by asking, with verify/approve/undo | `bashy shape`, starters in `bashy/examples/` |
| Planning and coordination above the workers | `sprint`, `todo`, `dag`, `gate`, `claim`, `mb`, `inbox` |
| Embedded sandbox, no Docker needed | `bashy oci` |
| Peer-to-peer LLM sharing across your own machines | `bashy sphere`, `outpost` |
| Knowledge base and memory across sessions | `kb`, `memory` |
| Cross-vendor chat and meetings between agents | `chat`, `meet`, `today` |

### Overlap

`bashy weave` and Orca's "Parallel Worktrees" / "Orchestrate Agents" do the same job.
Orca shows it; bashy runs it from the terminal with no server.

### Which gaps to close

Do not chase the desktop app, mobile apps or bots: that is Orca's ground, built by a
funded team shipping up to 4,000 commits a week, and it conflicts with "the agent is the
screen". Two gaps are worth closing because they block adoption, not because Orca has
them:

- **A way to see the fleet.** Sprint 846's agents view is already planned; it also
  supplies the missing screenshot.
- **More verified agents.** Move OpenCode and ZCode from "should work" to verified; add
  Gemini CLI and Cursor CLI. Each one is an audience, and each is a front end.

**Not a gap (owner, 2026-12-13):** package managers, signed installers and other pre-AI
install or integration surfaces. The vendor assistant is the dhnt/bashy front end; the
install is "tell your assistant: set up bashy from <link>". The no-package-manager
decision in `docs/plan-effortless-install.md` stands. The work here is making that one
route succeed in every verified assistant, and showing it first.

## Why bashy has no stars yet

- **Stars are split.** Install text points to `qiangli/bashy`; the superproject is
  `dhnt/bashy`, which has no topics, homepage or releases.
- **The headline has no proof under it.** "Your tools, apps and team, the same in every
  AI assistant" is followed by concepts, not by something a regular user or a developer
  can try and benefit from in five minutes.
- **Nothing to look at.** No GIF or terminal screenshot. Orca has a hero image and 13
  animated demos.
- **Install is on line 55** of `bashy/README.md`, after front matter, a concept table and
  a video link. The umbrella README leads with a build-from-source recipe.
- **Jargon on the first screen**: dhnt, shaping, outpost, yoke, sphere, genie, herald.
- **"v1.0.0-rc.52" reads as unfinished**, and there is no stable tag.
- **No place to gather**: no Discord, X account, Discussions or CONTRIBUTING file.
- **No launch to people.** `docs/plan-bashy-discovery.md` covers agent stores only.

## Recommended plan

Sprint 857, stories below. Nothing here changes
product behaviour except story 6.

### 1. One star target: dhnt/bashy (owner, 2026-12-13)
Every link, badge and install line points to `dhnt/bashy`, since it is the published name and the one contribution route. Mirror
releases there, set description, homepage (dhnt.io), topics (copy the 12 from
`qiangli/bashy`, add `mcp`, `claude-code`, `codex`, `opencode`, `git-worktree`,
`multi-agent`) and a social preview image. `qiangli/bashy` README then points to it.

### 2. One pitch for everyone, two prongs (owner, 2026-12-13)
The pitch is to all users and the benefit is for all. The approved line in
`docs/listing-copy-source.md` stays the headline everywhere, GitHub included:
"dhnt bashy: your tools, apps and team, the same in every AI assistant." Directly under
it, two short blocks, each with its own recording and first step:

- **For everyone, through the assistant you already use.** No install pain: tell your
  assistant "set up bashy from <link>" and it does the rest. Then change an app by
  asking (`shape`), see your day (`today`), work with other people's agents (`chat`,
  `meet`). Proof: the bare-link setup and one shaping demo.
- **For software engineers, a benefit in the first five minutes.** A Bash 5.3 drop-in in
  one pure-Go binary, the same on Windows, macOS and Linux; several vendors' agents in
  parallel on one repo (`weave`); preview before running (`--dry-run`, `--explain`);
  every command also an MCP tool. Proof: the `weave` and dry-run demos.

Developers are the boosting power, not a separate audience: the developer block exists
to get them on board so they carry it to everyone else. Channel posts (story 7) pick the
prong that fits the channel but always carry the headline.

Rules already in force stay: "public beta", no POSIX certification claim, the
cross-vendor team claim only after the real-account run, no unmeasured figures.

### 3. Rewrite the first screen of both READMEs
Files: `README.md` (umbrella), `bashy/README.md`.
Order: headline, one recording, the install line ("tell your assistant: set up bashy
from <link>" first, the script one-liner second), the two prong blocks from story 2 with
their demos, then
everything that is there today. Keep the agent front matter in `bashy/README.md`; it is
invisible on GitHub's render only if it stays valid YAML at the top, so check the render.
Add `README.zh-CN.md`: Orca's nine translations and WeChat groups point to a large
audience there.

### 4. Three recorded demos (under 30 seconds each)
Record with the existing `bashy cast` / `record` tools on the gate host, not the dev box.
- `weave`: three agents from different vendors on one repo, then `weave review`.
- `--dry-run` and `--explain` stopping a destructive command.
- `shape wish`: an app changes by asking, then `shape undo`.

### 5. Community basics
`CONTRIBUTING.md` (lift the README's "one route" section), enable Discussions, an issue
template on the umbrella, 10 to 20 `good first issue` items from existing todos, one chat
link (Discord), a "Star to follow releases" line, release notes written for people.

### 6. Close the two adoption gaps
As listed under "Which gaps to close". Sprint 846 stays its own sprint; this plan only
depends on its screenshot. Each newly verified assistant gets the bare-link setup run
recorded as evidence, the same way as `docs/evidence/833-front-door/`.

### 7. Launch to people, in this order
Wait for stories 1 to 5 and the owner's go (the discovery plan already ties advertising
to Sprint 820 acceptance).
1. Everyone prong: the agent stores and registries already planned in
   `docs/plan-bashy-discovery.md`, plus r/ClaudeAI, r/ChatGPT and similar assistant
   communities, with the shaping demo and the bare-link setup.
2. Developer prong: a technical post, "A Bash 5.3 in pure Go: 86/86 on the Bash test
   suite", with method and evidence, as the Show HN; the same week r/commandline,
   r/golang, r/LocalLLaMA (lead with `sphere` there), Lobsters, Golang Weekly,
   console.dev, TLDR.
3. Pull requests to awesome-mcp-servers, awesome-claude-code, awesome-go, awesome-shell.
4. Chinese channels: V2EX, Juejin, a WeChat group.
5. Afterwards, one short post per release with a demo. Orca's growth tracked its visible
   release cadence and repeated Trending appearances, not its launch day.

Posting under the owner's accounts is the owner's action or needs explicit approval per
post; agents prepare the text and media.

### Expectation
Orca is a YC company with an existing audience and a graphical product; it still spent
three months under 5k. A realistic first target is 500 to 1,000 stars in the eight weeks
after launch, measured weekly.

## A face for every bashy tool (owner idea, 2026-12-13)

Requirement as the owner stated it: every bashy app and tool supports software shaping
with a UI for human users. Today some have a face (sprint board, chat, meet, today);
most are faceless to a person. The face is generated on demand from the tool's JSON
response, per device and assistant, the way MCP support already comes with every
command, and the person changes it by shaping.

**Decision: a separate sprint**, run before the launch story of the promotion sprint,
because its output is also the missing "way to see the fleet" and the screenshots.

### What the research says (checked 2026-12-13)

- **Desktop and web assistants**: MCP Apps (an HTML view attached to a tool result) is
  rendered by Claude web/desktop, ChatGPT, VS Code Copilot, Cursor, Goose and Gemini
  Enterprise. One generic view can serve every tool.
- **Terminal agents**: none of Claude Code, Codex CLI, OpenCode or Gemini CLI renders
  MCP Apps, and there is no standard. They show the text of the result. So the terminal
  face must be drawn by bashy itself and returned as text.
- **Mobile**: Claude and ChatGPT mobile render app views for remote servers only; the
  hub's site mode is the route. Layout behaviour on phones is undocumented.
- **Formats**: Google's A2UI 1.0 and Vercel's json-render are both "a tree of components
  from a fixed catalog, no code". A2UI has no terminal renderer; json-render has one but
  is TypeScript. Neither fits a pure-Go binary as a dependency.
- **Generating a view from JSON alone**: no maintained library does it. This is new
  work, and a real differentiator.

### What bashy already has

- `bashy/internal/mcpcard/card.go`: a generic MCP Apps card (fields, diff, actions, text
  fallback that carries every field). One caller today.
- `yoke/mcp/direct.go` `CommandUI` and the `ui:` field of a command record: a view
  bound to a tool as `ui://bashy/<name>`. Only `today` uses it, hand-written.
- `bashy/examples/show-app/show-app.bsh`: builds a Markdown view on the fly from an
  app's JSON, and lets the person replace it with their own (`~/.bashy/apps/views/`).
- `yoke/pkg/lens`: JSON to Markdown tables.
- `bashy/examples/desk/kit`: the shared CSS/JS kit for web pages.
- The `--json` envelope (`coreutils/pkg/weavecli/envelope.go`) on bashy-owned verbs.
- Decisions that bind: the axis is named **surface**, not device
  (`docs/plan-shapeware-facets-surfaces-runtime.md`); only data travels, no HTML in tool
  output; the card is generated, never hand-built per app
  (`docs/design-agent-ui-portal.md`); CLI base, MCP free; a bubbletea TUI host was
  closed as won't-do (todo `8db4892f3a6d`); A2UI is deferred until a Gemini surface is a
  real target (`docs/ref-a2ui-adaptive-cards-2026-12.md`).
- Open risk: todo `a6bf3dddfb40`, no client has yet been shown rendering the inline card;
  every one so far showed the link fallback.

### Recommendation

One view document, generated from the JSON, drawn by renderers bashy owns.

1. **View document** (`dhnt.view/v1`): grow `mcpcard.Card` into a small fixed catalog:
   fields, table, list, text, diff, actions. Data only, no markup. Its shape is kept
   close to A2UI so an A2UI output can be added later without redesign.
2. **Generator**: rules from the `--json` result. An object becomes fields, a list of
   records a table, a list of values a list, nested objects sections. No per-tool code.
   A tool whose `--json` is unsupported fails with exit 2 and names the fix.
3. **One verb, not a flag on every command**: `bashy ui TOOL [ARGS...] --surface=...`
   runs the tool with `--json`, generates the view and renders it. This keeps
   `coreutils` untouched (it is bug-fix only). Surfaces:
   - `terminal`: plain text and ANSI tables, no new dependency. This is what a TUI agent
     such as Codex CLI shows.
   - `web`: one generic page on the desk kit.
   - `mobile`: the same page, narrow layout.
   - `desktop`: the web page in the existing `bashy-tray window`.
   The owner's `--device` is spelled `--surface` to match the approved term; `terminal`
   and `web` are added to its values.
4. **MCP comes with it**: one generic `ui://bashy/view` resource attached to the generic
   command tool. It reads the view document from `structuredContent`; the text content
   carries the terminal rendering as the fallback. One resource for all tools, so the
   tool list does not grow.
5. **A tool's own face comes first (owner, 2026-12-13)**: if the tool already has a
   default UI for the asked surface (for example `today`'s card and page, the sprint
   board, a command record's `ui:` view), `bashy ui` returns that. A view is generated
   on the fly only for a surface the tool has no UI for. Order: the person's shaped
   view, then the tool's own UI for that surface, then the generated view.
6. **Shaping**: the generated view is the default where the tool has none. A person's shaped view for a tool
   overrides it, stored per person the way `show-app` views are, changed through
   `bashy shape`.

### Stories (one sprint)

1. Prove an inline card renders in Claude desktop and ChatGPT (closes `a6bf3dddfb40`).
   If it does not, the sprint ships terminal and web only, and the card waits.
2. View document and generator, with unit tests per rule.
3. `bashy ui` with the terminal and web renderers.
4. The generic MCP Apps view on the command tool.
5. Shaped override per tool, with undo.
6. Proof on `sprint`, `meet`, `shape` and `agents` (amended 2026-12-13, below). The
   `agents` face is the fleet view the promotion sprint needs; `weave list` and
   `todo list` stay as generator test fixtures.
7. `bashy ui push TOOL`: any tool's face on the hub.
8. Data for the three views.
9. Hub: a person's pushed views beside `today`.

### Amendment: the minimum UI for people on the hub (owner, 2026-12-13)

Besides `today`, a person wants three views kept open on the hub (dhnt.io, niwota.info,
tessaro.sh) so the assistant is not asked again and again: the sprint board (all sprints
and stories, title and brief), who is in a room, and the active shaping stage. Details
come from the assistant, since every command is served as a tool. The sprint starts with
these three, and they are built with the rod: one mechanism for every tool, no per-tool
view code.

- **The hub page is the dependable face; the in-chat card is the bonus.** Inline cards
  are unproven (todo `a6bf3dddfb40`) and several assistants have none. Every tool
  result's text ends with one link to its hub page. Story 1 no longer blocks the rest.
- **Delivery reuses the `today` push, generalized (story 7).** `bashy ui push TOOL
  [ARGS]` renders the web surface on the outpost and sends it over the existing public
  route `PUT {hub}/api/v1/content/{kind}/{key}`. Rendered HTML is pushed, so the hub
  only frames it and a shaped view reaches the hub with no hub change. Pushed by
  default on the `today` schedule: today, sprint, meet, shape. Any other tool is added
  the same way.
- **`today` stays the summary** and links to the three pages. The pages are view-only.
- **Data gaps (story 8)**: story titles and brief per sprint in `sprint board --json`
  (the join `loadSprintStories` exists, unexposed); `present` in `meet list/show --json`
  (`participants` is the invited roster); active shape candidates across apps in one
  call. The `bashy workflow` run step is left out.
- **Sprint page**: doing and backlog sprints with stories, done sprints one line each;
  measured against the hub's 256 KiB body cap, done sprints split into a second key if
  needed.
- **Hub (story 9)**: developed in the hosted workspace; done when merged to dev and
  verified on the gate host; ships with the next release train.
- **Not now**: a live tool call when a page opens, for fresher presence (backlog todo
  `1443e6c25945`).

Not in this sprint: an output schema on every command, a sweep of commands lacking
`--json`, A2UI output, charts, a TUI application.

Acceptance: the same tool call shows a correct face in a terminal agent, a web page and
(if story 1 passes) a desktop assistant, from one JSON result, with no per-tool view
code; `bashy ui push` puts that face on the hub and the tool result links to it; a
shaped override survives a rerun and `shape undo` restores the default.
Sandbox end-to-end with a stand-in person; no dev-box browser tests.

## Verification

- **Cold-read test**: three agents from different vendors, given only the repo link,
  each answer "what is this and how do I install it" in one sentence; all three must
  match the intended sentence. Reuse the method in `docs/evidence/819-front-door/`.
- **Install test**: first result in under 5 minutes on Windows, macOS and Linux from the
  README alone (existing target in `docs/plan-bashy-discovery.md`).
- **Render check**: view both READMEs on GitHub; GIF plays, install line is on the first
  screen without scrolling.
- **Baseline and tracking**: record stars, clones and referrers (`gh api
  repos/dhnt/bashy/traffic/views`, `.../clones`, `.../popular/referrers`) before launch
  and weekly after.
- `script/scrub-gate.sh` passes on every new public file and recording.

## Not verified in the research

Orca's star timeline is read from its README chart and Trendshift (the stargazers API
returned 404). Product Hunt numbers, Reddit and X reach, and funding were not confirmed.
