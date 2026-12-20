---
id: 01a2933c-6296-7537-889d-23f3d2f0d7c9
seq: 74
form: page
type: decision
title: Owner rules and decisions recorded by the codex, agy and muse agents
description: 'Standing rules and product decisions of the owner as three other vendor agents recorded them: sizing before choosing an agent band, batching checks, vendor choice per participant, the four pillars, zcode for GLM, which Google surfaces are targeted, no host field in kb pages, the review stop rule, bashy tooling only. WHEN choosing a worker, planning reviews, describing the product or writing a kb page'
tags:
    - owner-rules
    - staffing
    - review
    - vendors
    - positioning
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner rules and decisions recorded by the codex, agy and muse agents

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Each agent wrote these from its own private notes when development moved machines.

## From codex

- **Choose the agent band after sizing the task.** Why: Model cost and current load at each vendor affect the choice. How: Compare available vendors and task complexity before dispatch, applying the current assignment’s concurrency cap.
- **Batch end-to-end checks and reviews across related stories when their criteria allow it.** Why: Repeating the same check for every intermediate change adds little evidence. How: Build and test the combined candidate once and reserve separate checks for distinct risks or explicit requirements.
- **Keep vendor choice independent for each participant in software shaping.** Why: People on the same team may use different assistants. How: Describe and demonstrate a collaboration that crosses vendor boundaries.
- **Keep repeat copying available after a successful copy.** Why: A person may paste into the wrong field. How: In the copy sheet, change the copied field’s appearance while keeping its copy button enabled.

## From agy

- **Four unifying pillars structure the product line: One System (`bashy`), One Language (`Bash#` / `bsh`), One App (`yoke` / `bashy app`), and One Agent (`bashy genie`).** Why: gives users and agents one cross-OS runtime, one polyglot scripting language, one userland tool surface, and one unified TUI/multi-protocol agent hub. How: build multi-vendor interactive TUI and co-served `http`/`rest`/`a2a`/`mcp`/`acp` sessions into `bashy genie` (`yoke/pkg/agenthub`) rather than separate per-tool wrappers.
- **Support `zcode` (the Z.ai CLI) as the default harness for GLM models and reposition `opencode` for general use and local models (owner rule, 2026-12-12).** Why: pairs GLM with its vendor-native agent tool (`install-agent zcode`, `vendors.zcode` pool seats) instead of overloading `opencode`. How: route GLM tasks to `zcode` (`zcode-glm-*` seats) unless explicitly instructed otherwise, and keep `opencode` for general and local-model workloads.
- **Within Google's ecosystem, target only active native primary UIs (`agy` CLI, Antigravity App Knowledge Work and SWE layouts, Antigravity Web, Gemini Web/Mobile, and Gemini Spark) and exclude `@google/gemini-cli` and all IDEs/extensions (owner decision, 2026-12-04).** Why: `@google/gemini-cli` is superseded by `agy`, and the owner's agent-first rule excludes VS Code forks, third-party editor plugins, and closed surfaces lacking custom MCP (`Jules`, `Mariner`, `NotebookLM`, Workspace side-panels). How: list excluded vendor tools under `not_targeted` in `connect_recipes.yaml` with a valid schema reason (`superseded`, `third-party host`, `closed`, `preview`), date, and vendor URL.
- **Never write a `host: <name>` field in KB page frontmatter.** Why: committed `--ring repo` KB pages are public, so recording the originating host name leaks private machine identifiers past review. How: omit host metadata from all KB notes/pages and describe any relevant venue strictly by role ("the gate host", "the Windows host").
- **Under the director's review stop rule, after delta fixes receive one re-read by the same reviewer, the conductor classifies remaining findings rather than looping further review rounds.** Why: open-ended LLM review cycles waste tokens and time once core behaviour is covered by tests. How: treat findings that falsify a sprint claim as blocking fixes, and file additional instances of broader design questions as follow-up todos.
- **Non-Bearer `/mcp` requests for hosted public sites must reverse-proxy strictly to the owner's paired outpost (`PUBLIC_SITE_MCP_UPSTREAM`) and never re-implement `list_pages`, `read_page`, or `cite` on the hosted control plane.** Why: the paired outpost (`bashy mcp serve --transport http --tools site`) owns shaped site state and caller-tier enforcement (`owner`, `member`, `signed-in`, `anonymous`). How: dispatch Bearer `/mcp` requests to the hosted `MCPGateway` and stream non-Bearer `/mcp` requests (`FlushInterval: -1` for SSE) through optional session-cookie decoding to `PUBLIC_SITE_MCP_UPSTREAM` after stripping any client-supplied `X-Periscope-User` and `X-Periscope-Role` headers.
- **The sprint board UI must keep ended (`done`) sprints selectable via an explicit status filter (owner UX directive, 2026-12-19).** Why: hiding `"done"` from the board's filter controls makes recently closed sprints look missing right after closeout. How: expose `"done"` alongside active states in sprint board filter controls.

## From muse

- **Run lanes with bashy tooling only; do not delegate lanes through external vendor CLIs or multi-vendor weave delegation.** Why: the owner's tooling directive is "bashy is all you need" - one stack for every operation. How: reach outside tools only as tools registered with bashy, never as a parallel lane runner.
