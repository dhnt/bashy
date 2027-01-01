# What bashy does

bashy is one program for your own computers: a shell, the standard command-line tools, and a place where you and your AI assistants work together. Public beta, open source.

## Key features

| Feature | In plain words | Source |
|---|---|---|
| **GNU Bash 5.3 compatible** | Run Bash scripts on macOS, Linux and Windows. All 86 of 86 tests of Bash's own 5.3 suite pass, as run by us. | [bashy README](https://github.com/qiangli/bashy#readme), [limits](https://github.com/qiangli/bashy/blob/main/docs/public-claims-evidence.md) |
| **All required POSIX utilities, and more** | The commands the POSIX standard requires are built in, with Go versions of GNU coreutils commands beside them. No system Bash is needed. | [Coverage](https://github.com/qiangli/coreutils#posix-certification-boundary) |
| **Bash#** | One file is both a script and a skill for your assistant: Bash, with typed Go and blocks of Python, TypeScript, Rust and others. | [Bash#](https://github.com/bashsharp/bashsharp) |
| **Software shaping** | Say in plain words how a tool should work. You check the change, approve it for yourself, and can undo it. Others keep their version. An opt-in trial. | [Software shaping](https://github.com/qiangli/bashy/blob/main/docs/software-shaping.md) |
| **A team of agents** | Agents from several vendors work on one project, each in its own copy. | [bashy](https://github.com/qiangli/bashy#readme) |
| **Every command for agents too** | bashy's own commands can answer as data, and your assistant can call them as tools over MCP. | [MCP server](https://github.com/qiangli/bashy/blob/main/docs/mcp-server.md) |
| **Your own computers, connected** | Share apps, local AI models and messages between your machines, without moving your files to a cloud. | [bashy README](https://github.com/qiangli/bashy#readme) |

## POSIX: where it stands

bashy is built for POSIX certification. It is **not yet certified**.

- **Utilities:** our base set covers the 102 required utilities that the test suite checks, and `gencat`, which the standard requires but the suite does not check. Of the 102, 92 are programs written in Go and 10 are shell commands. [How we count](https://github.com/qiangli/coreutils#posix-certification-boundary)
- **Last full test run, 19 November 2026:** the suite counted 9,270 of 9,337 results in its pass group. That group also holds results marked as not supported, not in use or not tested under our declared profile. 67 are still open: 4 failed, 54 gave no clear result and 9 need a check by hand. [Status](https://github.com/qiangli/bashy/blob/main/docs/vsc-pcts-run-status.md)

This was our own run of the test suite. Only the certification body can certify.

## Runs on

macOS with an Apple chip, Linux and Windows, both on Intel/AMD and Arm. [Install](https://github.com/qiangli/bashy/blob/main/docs/install.md)

## The AI lab

Where bashy is built and tested:

- a Mac with 36 GB of memory and 2 TB of disk
- an AMD computer with 128 GB of memory and 2 TB of disk
- Linux servers on DigitalOcean and AWS
- rented NVIDIA GPU machines, on AWS and elsewhere, for the AI video examples

**The team:** bashy is built with AI agents and models from many makers: Codex, Claude, Antigravity (agy), Muse, GLM, Kimi and DeepSeek. Thank you all.

<sub>Names belong to their owners; no endorsement is implied.</sub>

I built it this way so you don't have to: bashy is one program and runs on an ordinary laptop. ;-)

## Start

Tell your assistant: "Set up bashy from dhnt.io." Or see [Get started](https://github.com/dhnt/bashy#readme).
