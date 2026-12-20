---
id: 01a2933c-5e2d-7aa2-a1b1-b594713c3d23
seq: 66
form: page
type: decision
title: 'Owner decisions: where code lives (core, optional, examples), independence and licences'
description: The frozen core versus optional commands, the graduation path from examples to core, the independence rule between commands and apps, the closed-system north star, and the licence and telemetry rules for third-party code. WHEN adding a command, tool, app or dependency, deciding between Go and a Bash# skill-script, forking an open-source app, or proposing a core change; keywords core, optional, examples, graduation, bsh, yoke verb, independence, licence, fork, telemetry, Independence Day.
tags:
    - architecture
    - core
    - examples
    - graduation
    - dependencies
    - licence
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner decisions: where code lives (core, optional, examples), independence and licences

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states the language rule ("New code is Go, a new skill is a
Bash# skill-script, third-party packages only in a Bash# fenced block") and "bashy is
all you need". This page keeps the placement rules around them.

## Core is lean and frozen

- Core is: Bash 5.3 (plus `--posix`), Bash#, all builtins, and the required POSIX
  coreutils (owner, 2026-12-13).
- Every yoke verb, plus `toolchain/`, `optional/`, `custom/` and `examples/`, is
  optional. Tiers: L1 foundation, L2 agent work, L3 the rest (`docs/command-tiers.yaml`).
- Never compile a yoke verb into the binary to fix an offline failure.
- Why: core stays lean and stable. Core is frozen once POSIX certified, and any change
  to it needs a new certification.
- Bash and Bash# stay one product. Bash# must remain a strict Bash 5.3 superset. This is
  a standing invariant (owner, 2026-11-24).
  - Do not revive a split between the engine and Bash#.
  - Flag any import of bashy, yoke, ycode or outpost from the bash or bashsharp modules.

## Target architecture

- `bsh` is the frozen certified binary: Bash 5.3, Bash# and the POSIX-required
  coreutils. It changes only with re-certification (owner, 2026-11-21).
- `bashy` is a thin, non-certified entry: the bsh engine, agentic hooks, the dispatcher
  and internal verbs.
- Every other command is its own on-demand binary in `optional/`, `toolchain/`, `yoke/`,
  `examples/` or `custom/`.
- The command surface is unchanged.
- Why: whole-bashy rebuilds that take hours are bad for shaping.

## Independence

- No non-internal command depends on another command, "even it means duplicate code"
  (owner, 2026-11-21).
- Sharing a library package is fine.
- Each command builds alone with its own pinned versions. Shaping one never alters
  another.
- No app depends on another app's module tree. Shared Go code reaches apps as versioned
  modules through a local Go module proxy, never by copying, vendoring or path rewrites
  (owner, 2026-11-23).

## The graduation path

- Three maturity levels (owner, 2026-11-09):
  1. `examples/`: alpha, any technology.
  2. `optional/`: beta, all platforms, an add-on.
  3. core: pure Go, permissive licence, `CGO_ENABLED=0`.
- Every new app, tool and Bash# skill-script, cross-party ones included, starts in
  `bashy/examples/<name>/`. It graduates `examples/` to `optional/` to bashy core
  (foundation, internal, or the default kb). Hosted placement is only a possible later
  step (owner, restated 2026-12-17). Why: new work is proven in the open first.
- Raise graduation as its own story when the criteria hold (`docs/comms-strategy.md`,
  section "Graduation").
- Every command under bashy `examples/` is a custom command (a Bash# skill-script) by
  default. A new verb goes into yoke or coreutils core only when absolutely necessary
  and clearly beneficial, after asking (owner, 2026-11-10).
- Local first (owner, 2026-11-13): anything missing goes into `examples/` as a Bash#
  skill-script plus `dag.md`, registered as a custom command. Every tool is provisioned
  through bashy (`bashy uv`, the embedded `bashy git`, `commands add`), never through
  host installers.
- Managing external tools as data, in an example and not as a core change, is preferred.
- Agent tools are installed through bashy, never by a separate route
  (owner, 2026-12-15).

## bashy builds apps and is not an app

- Features land as verbs, MCP tools, Bash# skill-scripts and data formats. No
  app-specific pages or flows in bashy or yoke (owner, 2026-12-07).
- App examples live only in fixtures or `examples/`.
- "Rod is more important than each app/service" (owner, 2026-12-15): when a request
  names several services, perfect the mechanism that adds one (`bashy apps`,
  `bashy commands` create, read, update, delete). The services are test data, not
  stories.
- Front door (owner, 2026-11-29): once an agent can run bashy, it never adds a tool,
  skill or MCP server itself. Deliver the rod (`toolbox`, `apps`). No catalogue and no
  top-N list. Favour shapeware when detected. Otherwise follow today's conventions and
  invent no format.

## Composition is data, glue is Bash#

- For apps built on bashy (owner, 2026-11-29):
  - composition (which parts, order, wiring, presets, variants) is data in YAML or JSON;
  - glue (CLI, dispatch, orchestration, host runners, adapters) is Bash#;
  - other languages appear only inside Bash# fences.
- Never hard-code a stage list in Go or Python. Adding or swapping a part touches only a
  data file and a script.
- Put this in worker briefs up front.
- The language rule applies only to bashy and its own repositories. It does not apply to
  apps built by users. For a user's app, recommend the stack on merit and never cite
  this rule (owner, 2026-12-04). Why: bashy provisions go, node, npm, python and uv.

## Plans carry a shaping hook

- Every plan includes software shaping or a designed extension point, and follows the
  UNIX philosophy: small, composable, optional verbs over plain data. Helpers are Bash#
  skill-scripts. Go only where a script cannot (2026-11-09; owner, 2026-12-10).
- bashy imposes no form, schema or workflow on projects.
- Name a shaping hook and a composition note per sprint.
- Features owners could shape themselves are "fish". File them only on real need.
  Present such designs as future input, not as stories.

## Vendor services

- Each vendor's native strengths (plan, search, image, voice, video, mail, drive) are
  reachable by any agent in one generic way: `bashy <verb> --provider/--route`
  (owner, 2026-11-12).
- Route order: oss, then vendor, then browser, then api.
- The verbs are bootstrap-registered custom commands. Core Go is only for the selector.
- `agentic <command>` (owner, 2026-11-13): the keyword is the opt-in to run or forge a
  self-improving `<command>.bsh`. Simple commands must never forge. The model is per
  skill-script, not per host.

## The Independence Day (north star)

- dhnt bashy as a closed system: apps are created and shaped with no external tool,
  source, package or module (owner, 2026-12-12).
  - Never depend on a third-party package manager.
  - The build image is FROM scratch with bashy only.
  - A missing capability is fixed in bashy (example: `tar -J`).
  - Toolchains are pinned in bashy's own source.
  - No outbound network inside builds: preload once, then sealed.
  - Command registration is for custom apps, not for the stack.
  - Count external inputs per build as a measured gate.
- "Air-gap ready" means self-contained with the network optional. It does not mean
  "air-gapped" (owner, 2026-11-30).

## Licences and third-party code

- Favour open source. Released code must be licence-clean (owner, 2026-12-15).
  - State it in the plan and the acceptance.
  - Write examples from the public API reference, never from a vendor SDK or sample.
  - Record source and licence. Update notices in the same change.
  - A bundled skill-script needs a compliance record: terms read at the source with URL
    and date, no credentials, no copied vendor code, marks, no card data, a recheck
    date.
  - An unclear term goes to the owner.
- Fork or build (owner, 2026-11-13, hard rule): fork a catalog app only when its licence
  is permissive (LICENSE read, not open-core) and it has at least 1k stars. Otherwise
  build. Either way it is a custom command in `examples/`, never core. Public wording
  describes the job only.
- No hidden phone-home (owner, 2026-11-13): remove, not just disable, third-party
  telemetry in forks. Replace it with bashy OTel that belongs to the owner: no default
  endpoint, never sent to dhnt. The only exception is a generic, non-sensitive up/down
  status for monitoring. Check with `script/no-phone-home.sh`.
- The shaping UI stays server-rendered Go `html/template`, with no JS build toolchain
  (owner, 2026-11-24).
