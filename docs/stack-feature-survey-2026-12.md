# The dhnt/bashy stack: what ships, and where each claim comes from

2026-12-14, Sprint 857 story S857-0. The pitch and the first screen of the
five READMEs (dhnt/bashy, dhnt/dhnt, qiangli/bashy, qiangli/bash,
bashsharp/bashsharp) may state only what this page lists as shipped. No new
measurement was made for this page; every figure is quoted from the source
named beside it.

## Shipped, by layer

| Layer | What ships today | Proof (verb or file) | Measured figure, if any |
|---|---|---|---|
| **bash** (interpreter, `qiangli/bash`) | A pure-Go GNU Bash 5.3 for Linux, macOS and Windows, no cgo, in one binary with the utilities | `bashy --posix -c 'echo ok'`; `bash/README.md` | 86/86 runnable fixtures of GNU Bash 5.3's own test suite on the three systems, and in both dialect modes in the sealed Linux gate (2026-11-10): `bashsharp/docs/claims.md` |
| **coreutils** (`qiangli/coreutils`) | The POSIX-required utilities and the GNU coreutils programs as pure-Go applets | `bashy commands --view posix` | 102 mandatory utility targets served by 92 applets and 10 shell commands, no external provider: `coreutils/README.md` |
| **Bash#** (`bashsharp/bashsharp`) | A strict superset of Bash 5.3: typed Go in shell text, fenced blocks (Python, TypeScript, Rust, C/C++, C#, Go, Bash, PowerShell), contracts (`@require`, `@ensure`, `@guard`) around `agentic` calls, a skill fence so one file is script and skill. Alpha | `bashy --bashsharp`; the tour, `bashsharp/tour` | Per claim in `bashsharp/docs/claims.md` |
| **bashy** (`qiangli/bashy`, with the yoke harness) | One install. Software shaping: wish, verify, preview, approve, undo, per person | `bashy shape`; `bashy/docs/software-shaping.md`; starters in `bashy/examples/` | none |
| | bashy's own verbs take `--json`, `--dry-run` and `--no-input`; a whole script is previewed with `bashy --dry-run script.sh` | `bashy/README.md`, "Agent-native output" | none |
| | Every command is also an MCP tool | `bashy mcp serve`; hosted route in `bashy/docs/vendor-integration-status.md` | none |
| | Agents of several vendors on one repository, each in an isolated git workspace, then review and merge | `bashy weave` | none |
| | Planning, memory and messages for agents and people | `sprint`, `todo`, `kb`, `inbox`, `mb`, `chat`, `meet`, `today` | none |
| | Sandbox, local models and tracing managed by bashy | `bashy oci`, `bashy ollama`, `bashy otel` | none |
| **outpost** (`qiangli/outpost`) | One agent per machine: pairs once, serves that machine's apps to signed-in people through the hub, keeps apps and files on the machine; pooled local models across a person's machines | `outpost/README.md`; `bashy sphere` | none |
| **dhnt** (`dhnt/dhnt`) | The sentence list: one command per situation, and the words with a precise meaning; word-forming rules; a Go reference implementation. Draft, version 0.10 | `sentences.md`, `dhnt.md` in that repository | 62 sentences, 45 executed by bashy's test suite and 17 checked for form: that repository's `README.md` |
| **Assistants** | Verified live: Claude Code, Claude chat (web), Claude Duet, ChatGPT (web), dots, Codex CLI (shell route), Antigravity CLI, Muse terminal agent | `bashy/docs/vendor-integration-status.md` | dated evidence per row there |
| **Install** | "Set up bashy from the link" through an assistant; one script line, checksum-verified, no service by default | `bashy/README.md`; `https://dhnt.io/install.sh` | none |

## Not shipped, or not verified: do not claim

- **POSIX certification.** Built toward POSIX.1-2016; not certified. Say "no
  POSIX certification claim is made".
- **A stable release.** Releases are release candidates; say "public beta".
- **The cross-vendor team as a measured fact.** Use the approved wording in
  `docs/listing-copy-source.md` until the real-account run is recorded.
- **`--json` and `--dry-run` on every command.** They are on bashy's own
  verbs, not on every POSIX utility.
- **OpenCode, ZCode, Copilot CLI, Grok, Gemini apps.** Marked "should work,
  not verified" in the vendor status page.
- **Inline views inside an assistant's chat.** Not yet shown live.
- **How well agents follow a skill, or spelling effects on models.** Both are
  stated as unmeasured in their own repositories.
