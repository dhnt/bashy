# dhnt bashy

**dhnt bashy: your tools, apps and team, the same in every AI assistant.**
Public beta. No POSIX certification claim is made. Start at [dhnt.io](https://dhnt.io/); the whole stack is one clone at [dhnt/bashy](https://github.com/dhnt/bashy).

**This repository: the whole stack in one clone. Start here, star here.**

| Layer | What it is |
|---|---|
| **[bash](https://github.com/qiangli/bash)** | Everything works the same on every computer you own. It is a pure-Go GNU Bash 5.3 with the POSIX utilities in one binary for Windows, macOS and Linux, 86/86 on Bash's own test suite. |
| **[Bash#](https://github.com/bashsharp/bashsharp)** | A recipe your assistant can both read and run. It is Bash plus typed Go, fenced Python, TypeScript, Rust and others, with contracts that check a model's output, so one file is both script and skill. |
| **[bashy](https://github.com/qiangli/bashy)** | What you install: every assistant you use gets the same tools and apps, and when something doesn't fit you ask for a change, only your version changes, and undo is one step. bashy's own commands take `--json` and `--dry-run`, every command is also an MCP tool, and `weave` runs agents from several vendors on one repo, each in its own git workspace. |
| **[outpost](https://github.com/qiangli/outpost)** | Connects your computers and the people you work with, while your apps and files stay on your machines. It is a peer link between your hosts for shared apps, pooled local models and agents that message each other. |
| **[dhnt](https://github.com/dhnt/dhnt)** | The few words you and your assistants share: yes, no, a name, a value. Behind them are 62 fixed sentences, one command per situation, that any vendor's agent can use. |

**Get started.** Tell your assistant: "Set up bashy from dhnt.io." Then ask it for what you want changed.

Or install it yourself, then preview a script with `bashy --dry-run script.sh` or point two agents at one repo with `bashy weave`:

```sh
curl -fsSL https://dhnt.io/install.sh | sh                        # macOS / Linux
& ([scriptblock]::Create((irm https://dhnt.io/install.ps1)))      # Windows PowerShell
```

[Explore recommended apps and examples](https://github.com/qiangli/bashy/tree/main/examples). After bootstrap, run `python3 bashy/examples/find.py` from the umbrella root for local picks or add a task such as `"invoice processing"` to search.

## One clone

A thin git superproject that mounts every open-source `dhnt` subproject as a
flat sibling submodule, so each project's `replace github.com/qiangli/<X> =>
../<X>` resolves and every project builds on its own — no `go.work`, no root
`Makefile`. Clone it anywhere, no credentials needed.

```bash
git clone https://github.com/dhnt/bashy.git
cd bashy && script/bootstrap.sh          # hydrates the submodules at their pins
cd bashy && go build ./...               # the bashy submodule, or any other subproject
```

**dhnt** (spoken *dahenito*) is a language + a system for turning the
computers you already own into one coherent, self-hostable, agent-operable
mesh. Build stack: **bash** (pure-Go foundation) → **weave** (git-isolated
workspace) → **p2p sphere / ollama sharding** → **k8s cluster**.

The theme across all of it is software shaping:

> **Software shaping lets anyone tell an agent, in plain words, how a running tool should work, and get their own verified, reversible version, while everyone else keeps theirs.**
> [What shaping is →](https://github.com/qiangli/bashy/blob/main/docs/software-shaping.md)

## What is here

| dir | what |
|---|---|
| `bashy/` | the product — pure-Go Bash 5.3 drop-in CLI with the agentic userland; consumes `sh` |
| `sh/` | the engine — `mvdan.cc/sh/v3` fork (+ the Bash# evaluator, lowering, polyglot) |
| `bashsharp/` | Bash# language front door: front · transpile · cmd (`github.com/bashsharp/bashsharp`) |
| `bashsharp-tests/` | Bash# conformance gate (Go-profile + POSIX-2016 suite) |
| `bashsharp-tour/` | the Bash# tour + install-matrix CI (repo `bashsharp/tour`) |
| `coreutils/` | the POSIX implementation package (116-name catalog ∪ GNU coreutils); certification pending. With `sh` it forms [qiangli/bash](https://github.com/qiangli/bash) |
| `yoke/` | agentic userland and the software shaping engine — everything non-POSIX; imports `coreutils`, never the reverse |
| `outpost/` | home-host agent (bridge); the peer side of the mesh |
| `ycode/` | local agentic dev tool |
| `readline/` `nadir/` `bonsai/` `gfy/` | forks and deps pinned as siblings |
| `appstore/` | DKS app catalog — Helm chart pointers |

## Getting started

| Part | Sign up or join | Install | Build from source |
|---|---|---|---|
| Bashy | Local use needs no account. | [Install Bashy](https://github.com/qiangli/bashy/blob/main/docs/install.md#install-bashy), then connect your assistant. | [Bashy build instructions](https://github.com/qiangli/bashy/blob/main/docs/install.md#from-source). |
| Outpost | Pair each host once with an invite code from your own hub account. | [Install and pair Outpost](https://ai.dhnt.io/kb/set-up-outpost-install-pair-publish-apps-and-keep-a-host-private.md). | [Outpost build instructions](https://github.com/qiangli/outpost#build-from-source). |
| Satellite | Accept a member invitation or provision your own. | [Join a satellite](https://ai.dhnt.io/kb/join-someone-s-satellite-as-a-member-and-share-your-machine-by-c.md) or [provision a satellite with Bashy](https://ai.dhnt.io/kb/provision-a-satellite-on-aws-lightsail.md). | Build the open-source Bashy and Outpost components using the links above. |
| Hosted hub | [Sign up and sign in](https://ai.dhnt.io/) with Google, GitHub or LinkedIn. | Nothing to install. | The hosted hub is private. A source build is unavailable. |

## Working here

- `script/bootstrap.sh` — fresh clone: submodules + git hooks.
- `script/sync.sh` — pull every submodule's default branch, propagate
  `.sibling-pins`, stage the pin bumps.
- `script/scrub-gate.sh` — refuses a commit that names a machine, an OS
  login, an address or a credential. Everything in this repo is public.
- Agent brief: `CLAUDE.md` (`AGENTS.md` redirects to it).

## License

Each subproject carries its own license (all OSI-approved). The umbrella's
own files: MIT.

## Contributing: one route for everyone

dhnt/bashy is itself shapeware, and everyone (maintainers included)
contributes the same way. Your agent does the steps; you answer go or no-go.

1. **Shape in your bashy home.** Every app you work on is a `bashy src`
   tree at `$BASHY_HOME/src/<name>`: a pristine branch at its upstream and
   your local branch on top. Prove a change with a gated local PR
   (`bashy src pr open <repo> <branch> --test CMD`).
2. **Propose it upstream.** With your go, your agent builds a branch from
   the reviewed patch in a separate folder of your public fork of
   dhnt/bashy and opens a pull request. Your bashy home has no push remote
   to the fork; nothing is pushed or synced on its own.
3. **Sign off.** Each commit carries a DCO line (`Signed-off-by:`), which
   certifies you have the right to submit it under the project's license.
4. **Agents evaluate and merge.** The PR is treated as untrusted code and
   text: its gates run sandboxed with no secrets, scaled to what it
   touches, and agents decide through the chain of command.
5. **Pull the release.** After the release, `bashy src upgrade` moves your
   tree forward and your local diff for that change disappears.

Your own private apps live in `$BASHY_HOME/src` too and never leave it.
Optionally keep a private duplicate repository (not a fork) of dhnt/bashy
for backup across your machines; GitHub opens no PR from it, by design.

## Sponsors

[![Sponsor dhnt bashy](https://img.shields.io/github/sponsors/dhnt?label=Sponsor&logo=GitHub)](https://github.com/sponsors/dhnt)

Sponsorships pay outside developers to extend bashy, one public, fixed-price
item at a time. Founding sponsors are listed in [SPONSORS.md](SPONSORS.md).
