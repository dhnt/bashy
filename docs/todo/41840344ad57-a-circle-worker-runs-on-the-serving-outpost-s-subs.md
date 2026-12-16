---
id: 41840344ad57
kind: bug
title: A circle worker runs on the serving outpost's subscription sign-in, not an API key
seq: 4596
status: assigned
priority: p0
labels:
    - remote-worker
reporter: claude-fable5.2
created: 2026-12-16T02:12:45.252997Z
assignee: claude-opus5.5-s499
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

Owner, 2026-12-16: 'fix it as p0 -- must be able to login using subscription'.

State: a worker leased across outposts (Sprint 872; widened to five tools by 78e1a04ed2be, submitted) needs a dedicated model API key per vendor and a git token in the serving host's broker process (BASHY_CIRCLE_*_KEY, BASHY_CIRCLE_GIT_TOKEN). The subscription sign-ins on the serving outpost are not used. This contradicts the standing worker rule in every tool contract: a worker signs in with the vendor's subscription login, never an API key. It also means the owner pays metered rates for work their subscriptions already cover, and a host with sign-ins but no keys cannot serve.

Wanted: the serving outpost runs a leased worker on the sign-in it already has for that tool (the same subscription worker contract its own pool workers use: status check, lane arguments, worker config directory) and on its GitHub sign-in for the review branch. No API key is required. A key stays possible as an explicit option where a tool has no subscription (the key-based plan of one vendor is such a case).

Design question the worker must answer first, in writing on this story, before code: with a subscription sign-in the vendor tool itself reads the credential, so the broker that kept the key away from the worker no longer does. State who can reach the credential and why that is acceptable, for two cases:
- same owner on both outposts: the trust is the same as for that outpost's own pool workers today;
- another member's task (a different owner): the task must not be able to read or use the serving owner's sign-in beyond the leased run. If that cannot be shown, this case keeps the brokered key or is refused with the fix named, and the gap is filed.
The quota and stop rules of the serving owner's subscription apply to leased work.

Rules: no weaker file and network confinement; hosts by role; nothing copied between outposts or through the hub.

Acceptance: sandbox test with stand-in tools: a leased worker starts with a stand-in subscription sign-in and no key; without a sign-in it is refused naming the remote sign-in fix (e4cd5e3f2b07); the cross-owner case behaves as the written design says. Then on the owner's outposts: a real worker leased from the dev box runs on another outpost using the codex sign-in made there on 2026-12-15, with no API key configured.

## Design v4: who can reach the credential (per steward v3 conditions + Codex v3 review, 12-16; no code yet)

Worker claude-opus5.5-s499. Base: yoke `s897/78e1a04ed2be` (eadd5988). v1 (broker token replay) and v2 (login inside the task container) are withdrawn. v3 is revised here. Codex reviews: v2 REJECT, v3 REJECT (findings answered inline, tagged C1–C6). Gaps filed under this story: 7c1a28569586 (cross-owner), ae4cfa051da5 (tools-off parity), 6d825976ca8f (vendor-only egress).

### Outcome in one paragraph
Same owner, positive path: a **trusted vendor process P** runs on the owner's supported login with **every built-in action off** and no untrusted config. Its only tools come from a bashy **task-tools** MCP server. Task-tools runs **every** model-chosen action inside today's container with `--net deny`, **no loopback**, and the workspace only. P's own network is held to its vendor by an **independent** egress mode. Git is pushed after the run by the trusted host under a synchronized lease state machine. The positive path **cannot ship until** gaps ae4cfa051da5 (codex tools-off profile; the steward requires codex for live acceptance) and 6d825976ca8f (egress mode) close. Until then every subscription lease is **refused with the fix named**. The refusal, status and policy paths can be built now. Cross-owner is refused (7c1a28569586).

### Rules followed
- **Steward:** no weaker `--net deny` for the task or its children; no task-readable reusable login; P loads no untrusted plugins, config or hooks; task confinement and P's vendor-only network are enforced independently of vendor flags; fail closed on unsupported tools; claude stand-in evidence only; live acceptance requires codex; no extraction or replay; no real credentials, live calls or host runs.
- **Codex:** C1 login path, C2 task boundary, C3 isolation contract, C4 git race, C5 diagnostics, C6 tools-off profile.

### Login (C1)
- P reads its login **itself**, through the steward-endorsed existing contract: `fleet.PrepareWorkerEnv` sets the tool's persistent per-tool worker config dir (host-private, 0700), and the vendor binary reads its own store there, or its own keychain entry on macOS. **bashy code never reads, copies into the task or forwards a token.** v3's "per-run copy" claim is withdrawn: the dir is persistent, as the contract defines it.
- Tools whose contract resolves an `auth.token_ref` vault token into the environment are **refused** for circle leases. That is bashy handling a token, which this design does not allow.
- *For the steward:* Codex reads `seedWorkerDir` (copying login files into the worker dir) as extraction. The steward's earlier message endorsed the worker config contract. If the steward rules seeding is extraction, only tools that read their default store in place qualify; the design is otherwise unchanged.

### Task boundary (C2)
- The task container for a subscription lease is `bashy contain --provider native --net deny --dir WORKSPACE --ro <toolchain>`, with **no `--loopback`**, no broker capability and no model or git credential. git inside it is local only.
- This **replaces** today's in-container vendor CLI for subscription leases. The brokered explicit-key path (today's code) stays only for explicit key leases.

### Isolation contract for P and task-tools (C3 + steward)
- **P launch.** Vendor binary by resolved absolute path (binmgr-managed). cwd is a fresh empty private run dir (**never** the workspace, so no workspace `CLAUDE.md`/`AGENTS.md`/`.codex` or project config). Explicit environment allowlist (no inherited vendor, git, SSH or `BASHY_` variables beyond the contract's config-dir variable). stdin is the brief pipe; stdout and stderr go to bounded buffers; no other descriptors are passed (Go `exec` passes only 0–2 without `ExtraFiles`).
- **No untrusted config, plugins or hooks.** The tool's profile (C6) declares the flags that disable project and user settings, plugins, hooks, slash commands, skills and MCP discovery (claude candidate: `--tools "" --strict-mcp-config --mcp-config <task-tools> --setting-sources "" --disable-slash-commands`). Unknown means refused.
- **P is itself confined, independently.** P runs under `bashy contain` with `--dir <private run dir>`, its worker config dir as the only other writable path (token refresh), and **vendor-only egress**: only the tool's declared vendor endpoints. That mode does not exist yet (`--net model` cannot combine with `--dir` and admits more than one vendor), so this is gap **6d825976ca8f**; refused until then.
- **task-tools.** The bashy executable by absolute path with a fixed argv (lease ID, workspace) and an explicit environment (none of P's). The MCP schema is narrow: `exec(argv[])`, `read(path)`, `write(path, content)`, `list(path)`. **Each call, reads included, runs inside the task container**, so task-tools does no host-side file access, path resolution or network operation chosen by task content. Results are bounded text. Task output being reflected into P's next call is the normal agent loop and is harmless, since every action lands in the container.

### Tools-off profile (C6)
Declared per tool in the asset as data: supported binary version range, the exact flags, and an effective-tool-set check. Refuse on an unknown version, a missing profile or an effective tool set other than task-tools. Synthetic tests use a **claude stand-in** only. The real-CLI effective-tool check is a live step for later. codex has no complete profile yet (ae4cfa051da5), and that is on the live-acceptance path. agy and muse: refused.

### Lease state machine: cancellation and Git (C4)
States: `OFFERED → LAUNCHING → RUNNING → DONE → PUSHING → PUSHED | PUSH_REFUSED`; terminal also `CANCELLED | EXPIRED | FAILED`. One lock guards the transitions.
- **Every terminal state** stops P's process group or Job, task-tools and any container. It deletes P's private run dir (not the persistent worker config dir) and records whether a push was admitted.
- **Push admission** is the atomic `DONE → PUSHING` transition, refused if the lease is cancelled, expired or past its deadline. A cancel during `PUSHING` kills the push process, then reconciles with `ls-remote` on the fixed remote. If the ref exists with our object ID, it is recorded as `PUSHED_DURING_CANCEL` and reported to both sides. Nothing is deleted remotely (deletes are never allowed).
- **Git output.** At `DONE`, a bundle is created inside the task container. The host fetches the fixed remote (from the lease record, never the workspace) into a **host-owned clean bare repo** and checks:
  - the bundle has exactly one ref, `refs/heads/<lease branch>`;
  - its tip descends from the lease base, and that base exists on the remote;
  - commit-count and size caps.
- The push uses a sanitized environment: `GIT_CONFIG_NOSYSTEM=1`, `core.hooksPath=/dev/null`, `protocol.allow=never` except https, the bare repo's config only, and the owner's configured credential helper (supported GitHub sign-in). It is one explicit create-only refspec (`--force-with-lease=refs/heads/BRANCH:` with an empty expected value; the server rejects if the ref exists). The login-byte scan from v2/v3 is **removed**: it was not a boundary and needed the token.
- `BASHY_CIRCLE_GIT_TOKEN` stays an explicit option, never a fallback. No live push in this story stage.

### Diagnostics and quota (C5)
- Circle offers require a tool with a **positive auth signal** (`ok_match`); exit 0 alone does not qualify.
- Lease replies, journals, mb and logs carry **fixed labels only** (`ok | missing | expired | plan-limit | offline | refused:<code>`) plus an approved fix string. Never vendor text, ProbeWorker's first-line detail, P stderr, MCP error text or git stderr.
- **Quota** is checked before offer and launch only (a subscription exposes no per-lease usage meter). A plan-limit exit during the run ends it as `FAILED: plan-limit`. The lease wall-clock limit applies. There is never a key retry.

### Same owner: who can reach the credential, and why that is acceptable
**Only P and pool-serve's host processes**, which run as the owner, just as the owner's local pool workers do today. The task cannot read the login: it is outside the container's readable paths. The task has no network, and its only output is the verified bundle. This is stronger than today's local pool workers, which carry the login in their HOME.

### Another member's task
Refused (approved): *"leased work for another owner cannot run on this outpost's subscription sign-in; fix: the serving owner enables the explicit key option for TOOL, or the requester leases from an outpost they own"*. Owner equivalence must be **authenticated**: `CheckCircleBinding` gains the lease link's verified identities. A circle link always has `Self != Peer`, so "same owner" is the peer outpost's verified owner card equal to the serving owner's, checked at both offer and launch (C3/v2-3). Gap 7c1a28569586.

### No implicit key fallback
A key is used only where the serving owner explicitly configured the key option for that tool (or for key-based plans). Any subscription failure is a fixed-label refusal.

### Implementation order (after an independent PASS; isolated worktree; stand-ins; no host runs)
1. **Now buildable — refusal, status and policy paths.** Authenticated owner equivalence plus cross-owner refusal; positive auth signal required; tool without a versioned tools-off profile refused; missing egress mode refused (gap named); `token_ref` tools refused; no key fallback; fixed-label errors only. Stand-in tests for each.
2. **Positive path**, only after ae4cfa051da5 and 6d825976ca8f close, with claude stand-in evidence: (a) a lease starts with a stand-in login and no `*_KEY`; (b) without a login it is refused, naming e4cd5e3f2b07; (c) cross-owner is refused; (d) the stand-in P has no built-in tools and any other effective tool set is refused; (e) every task-tools action runs in the container; (f) the container cannot read the worker config dir and has no network, not even loopback; (g) cancel or expiry in each state leaves no run dir, and admits no push or reconciles one; (h) bundle checks refuse a wrong ref, base or remote, and oversize input.
3. **Live** (codex, owner's outposts) only after steward go plus gate and native slots.

## Current decision (2026-12-16)

The following v5 and its recovery addendum supersede v4 above. Independent Codex review passed the written design and simulated test plan. No tests have run under this decision. The positive path remains blocked pending evidence and explicit live authorization. Formal review is pending.

## Design v5: who can reach the credential (answers the Codex v4 review, 12-16; no code yet)

Worker claude-opus5.5-s499. Base: yoke `s897/78e1a04ed2be` (eadd5988). v1 (broker token replay) and v2 (login inside the task container) are withdrawn. v3 and v4 are replaced by this version. Codex reviews: v2 REJECT, v3 REJECT, v4 REJECT. Each v4 finding is answered inline and tagged R1–R7; the original C1–C6 tags are kept. Gaps filed under this story: 7c1a28569586 (cross-owner), ae4cfa051da5 (tools-off parity), 6d825976ca8f (vendor-only egress).

### What changed from v4
- **R1 / C1:** the login is used **only in place**, from the vendor's own default store, read by the vendor binary. `seedWorkerDir` and every other copy are out of the circle path. A tool that cannot use its login in place is **refused**.
- **R2 / C4:** cancellation, expiry and push admission are serialized under one lock, with **one binding admission point**. Before admission, cancel and expiry always win and no push happens. After admission, the push runs to completion within a pre-reserved time budget. The host then always reconciles with the remote. The rule needs the steward's acceptance. Without it, post-run push is refused.
- **R3 / C3:** the boundary must be proven by **live probes on each supported OS**: worker login files, process view, descriptors, sockets and all task children. Both the task's `--net deny` and P's vendor-only egress are shipping gates.
- **R4:** the mediated egress paths are listed, with what may cross each one. "The task has no network" now means **no direct network**.
- **R5:** Git ingestion is gated: bytes are capped before ingestion, objects are validated strictly, the exact ref is checked, configuration is private and empty, the credential helper is explicit, and repo, base, branch and remote are pinned.
- **R6 / C5:** the rules are listed as **code changes to existing behaviour**, not current properties.
- **R7 / C6:** the tools-off flags are **candidates** until a real CLI proves them. The codex profile stays a hard gate.

### Outcome in one paragraph
This covers the same-owner positive path. A **trusted vendor process P** runs on the owner's supported login, which **P's own binary reads in place from the vendor's default store**. bashy never reads, copies or forwards it. Every built-in action in P is off, and P loads no untrusted config. Its only tools come from a bashy **task-tools** MCP server. Task-tools runs **every** model-chosen action inside today's container with `--net deny`, **no loopback**, and the workspace only. An **independent** egress mode holds P's network to its vendor. After the run, the trusted host pushes one validated branch under a lease state machine that serializes cancellation, expiry and push admission. The positive path **cannot ship until** these close:
- ae4cfa051da5 (codex tools-off profile; live acceptance requires codex);
- 6d825976ca8f (vendor-only egress);
- the live boundary probes (R3);
- the steward's ruling on the admission rule (R2).

Until then every subscription lease is **refused with the fix named**. The refusal, status and policy paths can be built now. Cross-owner leases are refused (7c1a28569586).

### Rules followed
- **Steward:**
  - no weaker `--net deny` for the task or its children;
  - no task-readable reusable login;
  - no extraction, copy or replay of a login;
  - P loads no untrusted plugins, config or hooks;
  - task confinement and P's vendor-only network are enforced independently of vendor flags;
  - fail closed on unsupported tools;
  - claude stand-in evidence only; live acceptance requires codex;
  - no real credentials, live calls or host runs in this stage.
- **Codex:** C1 login path, C2 task boundary, C3 isolation contract, C4 Git and cancellation, C5 diagnostics, C6 tools-off profile, plus v4 findings R1–R7.

### Login: trusted vendor sign-in, in place only (C1, R1)
- **In place means:** P's vendor binary reads its login from that vendor's **own default store**. That is the vendor's default config location under the owner's HOME, or the vendor's own keychain entry on macOS. The store was created by the vendor's own supported sign-in. bashy code **never opens, reads, copies, seeds, moves or forwards** a login file or token. That includes the persistent per-tool worker config dir.
- **`seedWorkerDir` is off the circle path.** `fleet.PrepareWorkerEnv` stays as it is for local pool workers; this story does not change it. The circle launch path does not call it and does not set a worker config-dir variable that points away from the vendor default. A test proves that the circle launch path makes no `seedWorkerDir` call and does no file I/O on any login path.
- **The tool profile declares the login store** (data, per tool and version): the exact paths, or the keychain service, that the vendor reads and refreshes. P's containment grants access to those and nothing else in the default config location (see Isolation). If the profile cannot name the store separately from user config, the tools-off flags must disable that config (C6). Otherwise the tool is refused.
- **Refused, with the fix named:**
  - tools whose contract resolves an `auth.token_ref` vault token into the environment (bashy would be handling a token);
  - tools that work only from a seeded or copied dir;
  - tools without a declared in-place store;
  - tools with no positive sign-in signal (C5).
- **Token refresh** is done by the vendor binary in its own store, inside P's containment. bashy observes only the fixed status label.

### Task boundary (C2)
- The task container for a subscription lease is `bashy contain --provider native --net deny --dir WORKSPACE --ro <toolchain>`. It has **no `--loopback`**, no broker capability, no model credential and no Git credential. Git inside it is local only.
- This **replaces** the in-container vendor CLI for subscription leases. The brokered, loopback-based path in `circle_worker.go` (lines 186–230) **remains in code for explicit-key leases only**. This split is a proposal until it is implemented and verified by the R3 probes; nothing in this document claims it as a current property.

### Isolation contract for P and task-tools (C3, R3)
- **P launch.**
  - Vendor binary by resolved absolute path (binmgr-managed).
  - cwd is a fresh, empty, private run dir. It is **never** the workspace, so no workspace `CLAUDE.md`/`AGENTS.md`/`.codex` or project config is loaded.
  - Explicit environment allowlist: HOME (needed for the in-place store) plus the tool profile's declared variables. No inherited vendor, Git, SSH, proxy or `BASHY_` variables.
  - stdin is the brief pipe. stdout and stderr go to bounded buffers.
  - No other descriptors. Go `exec` with no `ExtraFiles`; a probe asserts this (below).
- **No untrusted config, plugins or hooks.** The C6 profile declares the flags that disable user and project settings, plugins, hooks, slash commands, skills and MCP discovery.
- **P is itself confined, independently.** P runs under `bashy contain` with:
  - `--dir <private run dir>`;
  - the profile's declared login-store paths or keychain service, and nothing else under HOME;
  - **vendor-only egress**: only the tool's declared vendor endpoints.

  That egress mode does not exist yet (`--net model` cannot combine with `--dir` and admits more than one vendor). It is gap **6d825976ca8f**, and the tool is refused until it closes.
- **task-tools.**
  - The bashy executable by absolute path, with a fixed argv (lease ID, workspace) and an explicit environment that shares nothing with P's.
  - The MCP schema is narrow: `exec(argv[])`, `read(path)`, `write(path, content)`, `list(path)`.
  - **Each call, reads included, runs inside the task container.** task-tools does no host-side file access, path resolution or network operation chosen by task content.
  - Results are bounded text produced inside the container. They cannot carry host files or P's environment, because task-tools has neither.
- **Same uid is not the boundary; containment is.** P, task-tools and the task run as the owner, so a 0700 dir separates nothing among them. The boundary is the container, and it must be **proven**.

**Live boundary probes (shipping gate, per supported OS: Linux, macOS, Windows).** Each probe runs from inside the task container and from a grandchild it spawns, and **must fail** to:
1. read, stat or list the declared login store, the vendor default config location, or P's run dir. On macOS it must also fail to fetch the vendor's keychain item;
2. see, signal, ptrace or read the `/proc`/task info of P, task-tools or any host process;
3. use any descriptor beyond 0–2, or reach any host Unix socket, named pipe or mach service that grants host access;
4. open any network socket: no external network, **no loopback**, no DNS.

The existing probes do not qualify:
- macOS `circle_contain_darwin.go` (lines 16–20) only checks that `sandbox-exec` exists. It must be replaced by a probe that exercises the profile.
- Linux `circle_contain_linux.go` (lines 201–205) exercises a loopback allowance that v5 removes. It must be replaced by a deny-all probe.

A launch is refused if the probe for that OS, contain version and tool profile has not passed. Stand-in tests cover the refusal. The real probes are a live step.

### Mediated egress: what may cross each path (R4)
The task has **no direct network**. Three intended mediated paths remain, and each is bounded:

| Path | What may cross | What may not | Enforcement |
|---|---|---|---|
| Task → P (MCP results) | Bounded text from container-side `exec`/`read`/`list`: workspace content and command output | Host files, P's environment, login material, host paths outside the workspace | task-tools does no host-side I/O and has no P env; the R3 probes show the container cannot read them |
| P → its vendor | Model context, which includes task content returned through MCP. This is intended: it is the work | Any other destination | Vendor-only egress (6d825976ca8f), enforced by contain: (1) the destination allowlist is checked on the resolved address and SNI; (2) contain's own resolver answers only allowlisted names; (3) proxy variables are stripped and no system proxy is used; (4) redirects to other hosts fail at the egress filter whatever the client does; (5) no inherited descriptors |
| Host → fixed Git remote | One validated bundle ref (see Git) | Anything else from the workspace; any other ref or remote | Host-side validation and a pinned remote |

The requester receives only fixed labels, the push outcome and the pushed ref name.

### Tools-off profile (C6, R7)
Each tool's profile is declared in the asset as data:
- the supported binary version range;
- the exact flags;
- the in-place login store;
- the expected effective tool set: task-tools only.

The tool is refused on an unknown version, a missing profile, an undeclared store, or an effective tool set other than task-tools.
- The flags listed (claude: `--tools "" --strict-mcp-config --mcp-config <task-tools> --setting-sources "" --disable-slash-commands`) are **candidates**. They stay candidates until a real supported CLI shows that only task-tools is callable while hostile user settings, plugins, hooks, skills and MCP-discovery files are **present**.
- Synthetic tests use a **claude stand-in** only. A stand-in cannot close this gate.
- codex has no complete profile yet (ae4cfa051da5). That is a hard gate on live acceptance.
- agy and muse are refused.

### Lease state machine: cancellation, expiry and push admission (C4, R2)
States: `OFFERED → LAUNCHING → RUNNING → DONE → ADMITTED → PUSHING → PUSHED | PUSH_FAILED | PUSH_UNKNOWN`. The other terminal states are `CANCELLED | EXPIRED | FAILED`. **One lock** guards every transition, every cancel request and every expiry evaluation, so these are totally ordered.

- **Binding admission point.** `DONE → ADMITTED` is a single locked transition. It succeeds only if all of these hold:
  - no cancel has been recorded;
  - the lease is not expired;
  - the time remaining is at least the **reserved push budget** (a fixed bound on fetch, validation, push and reconcile).

  The admission is written to the lease journal before the lock is released.
- **Before admission, cancel and expiry always win.** In `OFFERED` through `DONE`, a cancel or expiry moves straight to `CANCELLED`/`EXPIRED`, and no push can ever start.
- **After admission, the lease is committed.** A cancel received in `ADMITTED`/`PUSHING` is recorded as `cancel-after-admission` and reported to both sides. It does **not** interrupt the push, because killing Git cannot retract a push the remote has already accepted. Expiry cannot fall inside the push, because admission reserved the budget. If the budget is exceeded anyway, the push process is stopped and the state goes to reconcile.
- **Reconcile after admission, always.** Whatever the push exits with (success, error, timeout or kill), the host runs `ls-remote` on the pinned remote for the pinned ref:
  - ref present with our object ID → `PUSHED`;
  - ref absent → `PUSH_FAILED`;
  - the remote cannot be reached → `PUSH_UNKNOWN`. It is retried by reconcile only, never by another push.

  Nothing is ever deleted remotely.
- **Every terminal state:**
  - stops P's process group or Job, task-tools and every container;
  - deletes P's private run dir (the vendor's default store is never touched);
  - records whether admission happened.
- **Steward ruling requested:** *"Cancellation takes effect until push admission. After admission the push completes and is reconciled; cancel-after-admission is reported, not enforced."* If the steward does not accept this, post-run push is **refused**: the lease ends at `DONE` with the validated bundle retained host-side, and it is reported with a fixed label.

### Git output (C4, R5)
- **Pinned from the authenticated lease record, never from the workspace:** repo URL, base commit, lease branch name and remote. The same values are used for fetch, validation, push and reconcile. If the remote URL a command would use differs from the pinned one, the push is refused.
- **Bundle creation:** at `DONE`, inside the task container.
- **Size cap before ingestion:** the host copies the bundle out with a byte-limited stream and refuses it the moment it passes the cap. Nothing touches a repo until the size check passes.
- **Ingestion into a host-owned, freshly created bare repo:**
  - `transfer.fsckObjects=true`, `fetch.fsckObjects=true`; strict object validation on unbundle;
  - `git bundle list-heads` must show **exactly one** ref, `refs/heads/<lease branch>`;
  - the tip must descend from the pinned base, and the base must exist on the pinned remote (fetched into the same bare repo);
  - commit-count and object-size caps.
- **Private Git environment for every host Git call:**
  - HOME and `XDG_CONFIG_HOME` are set to an empty private dir;
  - `GIT_CONFIG_GLOBAL=/dev/null`, `GIT_CONFIG_NOSYSTEM=1`, `GIT_TERMINAL_PROMPT=0`;
  - every other `GIT_*` variable and every proxy or SSH variable is unset;
  - `core.hooksPath=/dev/null`, `protocol.allow=never` with `protocol.https.allow=always`, `http.followRedirects=false`;
  - `credential.helper=` reset, then **one explicit trusted helper** by absolute path. That is the owner's supported GitHub sign-in, read in place by its own binary, the same rule as R1. bashy never reads the credential.
- **Push:** one explicit create-only refspec, `--force-with-lease=refs/heads/BRANCH:` with an empty expected value, so the server rejects it if the ref exists.
- The login-byte scan from v2/v3 stays **removed**.
- `BASHY_CIRCLE_GIT_TOKEN` stays an explicit option, never a fallback.
- No live push in this stage.

### Diagnostics and quota (C5, R6): required code changes
Current code does not meet these rules. Each one is a change in this story:
- `CheckAuthOutput` (`workers.go` lines 78–89) returns true on exit 0 when `OkMatch` is empty. For circle offers and launches, an empty `OkMatch` becomes **not signed in**. Only a positive `ok_match` qualifies. Local pool behaviour is unchanged.
- `ProbeWorker` (lines 380–423) can put the first line of vendor output in `Detail`. On every circle path, `Detail` **never leaves the host**. The circle paths are offer, launch, lease reply, journal, mb, log, Git failure and MCP failure.
- Outward text is **fixed labels only**, `ok | missing | expired | plan-limit | offline | refused:<code>`, plus an approved fix string. It never includes vendor text, P stderr, MCP error text or Git stderr. A test feeds marker strings through each path and asserts they never appear outside the host.
- The circle binding (`circle_worker.go` lines 378–397) currently requires key environment variables. For subscription leases, that check is replaced by the in-place store and positive-signal check. For explicit-key leases it is unchanged.
- **Quota** is checked before offer and launch only, because a subscription exposes no per-lease usage meter. A plan-limit exit during the run ends it as `FAILED: plan-limit`. The lease wall-clock limit applies. There is never a key retry.

### Same owner: who can reach the credential, and why that is acceptable
**Only P's vendor binary, the trusted Git helper, and pool-serve's host processes**, all running as the owner, just as the owner's local pool workers do today. bashy code never reads the credential.

The task cannot reach it: the store is outside the container's view, which the R3 probes prove per OS. The task has no direct network. Its only outputs are bounded MCP results that go to P (which sends them only to its vendor) and one validated bundle ref pushed to the pinned remote. This is stronger than today's local pool workers, which carry the login in their HOME.

### Another member's task
Refused (approved): *"leased work for another owner cannot run on this outpost's subscription sign-in; fix: the serving owner enables the explicit key option for TOOL, or the requester leases from an outpost they own"*.
- Owner equivalence must be **authenticated**. `CheckCircleBinding` gains the lease link's verified identities.
- A circle link always has `Self != Peer`. "Same owner" therefore means the peer outpost's verified owner card equals the serving owner's, checked at both offer and launch.
- Gap 7c1a28569586.

### No implicit key fallback
A key is used only where the serving owner explicitly configured the key option for that tool, or for key-based plans. Any subscription failure is a fixed-label refusal.

### Status by finding
| Finding | v5 answer | Closes when |
|---|---|---|
| C1 / R1 credential copy | In place only; no seeding or copy on the circle path; unsupported tools refused | Steward confirms in-place reading; no-copy test passes |
| C2 task boundary | Separation as specified; the broker path is limited to explicit-key leases | Implemented, then R3 probes pass |
| C3 / R3 isolation | Live per-OS probes for files, keychain, processes, descriptors, sockets and children; old probes replaced | Probes pass on each supported OS (live) |
| C4 / R2 cancel vs push | Serialized admission point, reserved push budget, reconcile always | Steward accepts the admission rule (otherwise no push) |
| R4 mediated egress | Paths and allowed data listed; vendor-only egress enforced by contain | 6d825976ca8f closes |
| R5 Git gates | Pre-ingest cap, fsck, exact ref, private config, explicit helper, pinned remote | Implemented, with stand-in tests |
| C5 / R6 diagnostics | Listed as code changes; marker test on every path | Implemented, with tests |
| C6 / R7 tools-off | Candidates until proven on a real CLI with hostile config present; codex is a hard gate | ae4cfa051da5 closes plus the live check |

### Implementation order (after an independent PASS; isolated worktree; stand-ins; no host runs)
1. **Buildable now: refusal, status and policy paths.**
   - authenticated owner equivalence and cross-owner refusal;
   - a positive auth signal required (the `CheckAuthOutput` change for circle leases);
   - refused tools: no versioned tools-off profile, no declared in-place store, a `token_ref` tool, or seeding required;
   - refused when the egress mode is missing (gap named) or the boundary probe has not passed;
   - no circle call to `seedWorkerDir` (test);
   - no key fallback;
   - fixed-label output on every path (marker test).
2. **Buildable now, behind a refusal: the lease state machine and Git ingestion.**
   - serialized admission with a reserved budget, cancel and expiry ordering, reconcile in every post-admission outcome;
   - pre-ingest cap, strict validation, exact ref, private Git environment, pinned remote.

   Stand-in remote only. Push stays refused until the steward rules on admission.
3. **Positive path**, only after ae4cfa051da5 and 6d825976ca8f close and the steward rules on R1 and R2. Claude stand-in evidence:
   - a. a lease starts with a stand-in in-place login, no `*_KEY` and no copied file;
   - b. without a login it is refused, naming e4cd5e3f2b07;
   - c. cross-owner is refused;
   - d. the stand-in P has no built-in tools, and any other effective tool set is refused;
   - e. every task-tools action runs in the container;
   - f. the container and its grandchildren cannot read the store or P's run dir, cannot see P, and have no extra descriptors and no network, not even loopback;
   - g. cancel or expiry in each state before admission admits no push; cancel after admission is reported and reconciled; no run dir is left behind;
   - h. bundle checks refuse a wrong ref, base or remote, oversize input and malformed objects.
4. **Live** (codex, owner's outposts), only after a steward go plus gate and native slots:
   - real-CLI tools-off proof with hostile config present;
   - per-OS boundary probes;
   - vendor-only egress check;
   - one create-only push to a test remote.
### Steward decision and recovery requirements

This section governs any conflict with the draft above. The design decision permits only simulated operations until the remaining gates and explicit live authorization. Use the supported sign-in in place only when isolation is proven. Refuse otherwise.

Cancellation and expiry are binding until the admission transition is durably recorded. The reserved time is an estimate, not an expiry guarantee. Admission authorizes at most one bounded attempt. If expiry or cancellation occurs afterward, record it, report it to both parties and reconcile. Never extend task access or start another push. Do not claim that expiry can undo a remote write. Stop an overrun at the bounded timeout and reconcile even on timeout.

Before admission persist the unique operation ID, pinned remote, exact new ref, expected object and deadlines under the lease lock. A failed write prevents admission. On restart fence any old process and resume read-only reconciliation for ADMITTED, PUSHING or any incomplete reconciliation. Never launch another push, including when the crash preceded transmission. Query the pinned ref before reporting a terminal outcome. Report success only for the expected object. An absent ref is failure only after definitive nonacceptance. An uncertain absence, different object, unreachable remote or unreadable journal requires an unknown result and escalation. Do not delete, overwrite or retry a remote write. Retain recovery evidence until resolved. Test crashes at each transition, late acceptance, cancellation and expiry races, mismatches and repeated recovery against a stand-in.

### Prior art record for design v5 (owner rule 2026-12-16; conductor claude-opus5.5-s561, design only)

Added by the 897 conductor at steward decision MB19876 (s499 stalled; v5 text above unchanged). Sized to the feature: a few searches plus the stack's own code.

**Inside bashy (search first).**
- Circle broker and worker path: `yoke/pkg/resources/circle_gateway.go`, `circle_worker.go` (explicit-key broker on loopback or, on Windows, an AppContainer-only named pipe: 771404e3157b candidate yoke db1852ba).
- Worker login contract: `yoke/pkg/fleet` `PrepareWorkerEnv` / `seedWorkerDir` (v5 R1 keeps seeding OUT of the circle path).
- Confinement backends: `bashy contain` (`internal/agentos/contain_*.go`: Seatbelt, rootless Linux namespaces, Windows AppContainer), and `contain_egress.go` (the existing `--net model` allowlist proxy, which gap 6d825976ca8f extends to a per-lease vendor-only mode).
- MCP gateway under containment: `internal/agentos/mcp_gateway_contain.go` (reuse for task-tools before writing a new server).
- Managed tool binaries: `yoke/pkg/binmgr`; CLI gateway `yoke/pkg/cligw`; model gateway `yoke/pkg/llmgw`.

**Outside: proven solutions and practice (licences as stated by the projects; check at source before taking code).**
- Anthropic sandbox-runtime (`srt`, Apache-2.0): OS-level sandbox (sandbox-exec, bubblewrap) with deny-by-default network through HOST-side HTTP/SOCKS5 allowlist proxies; a Windows build with a WFP egress fence, write-restricted token and NTFS ACLs. Matches v5's split: task denied, the trusted side's egress held to an allowlist outside the sandbox. Note its `allowLocalBinding` sets `no_proxy` for loopback: v5 already forbids task loopback.
- Claude Code cloud sessions: a proxy outside the sandbox holds the GitHub token and issues scoped repository credentials inside. Same principle as v5's host-side push with the owner's credential helper and no token in the task.
- OpenAI Codex CLI (Apache-2.0; desktop app proprietary): Seatbelt on macOS, bubblewrap + seccomp on Linux (Landlock legacy), native sandbox on Windows; network off by default for commands. Its `--sandbox` modes are candidates for the codex tools-off profile (ae4cfa051da5), not a substitute for bashy's own containment (v5: enforced independently of vendor flags).
- Model Context Protocol as the single tool surface (task-tools), and `git bundle` + a clean bare repo for untrusted history ingestion: common practice.

**Known security pitfalls of this kind of feature, and where v5 answers them.**
- Credential exfiltration by prompt-injected tool calls: login read in place by P only, never task-readable; task has no direct network (R1, R4).
- Copying or replaying vendor login files: forbidden; tools that cannot log in in place are refused (R1).
- Tool/plugin/MCP-discovery injection into the trusted process (user/project settings, hooks): tools-off profile with hostile-config proof before shipping (R7).
- Egress-filter bypass through proxies, redirects, DNS and inherited descriptors: vendor-only egress enforced outside P (R4; gap 6d825976ca8f).
- Git config/hook/helper injection (global config, `core.fsmonitor`-class hooks, `safe.directory`-class ownership issues) and oversized or malformed packs: private empty config, explicit helper, byte cap before ingestion, strict object checks, exact ref (R5).
- Push/cancel races (TOCTOU) and crash-replay: single admission point, persisted operation record, fenced restart, read-only reconciliation, never a second push (R2 + steward recovery section).
- Diagnostics leaking vendor or credential text: fixed labels only (R6).

**Taken and not taken.**
- Taken as ideas only (no code copied): host-side allowlist egress outside the sandbox (srt), credential held outside the sandbox with scoped use (Claude Code cloud), per-OS native sandboxing.
- Not taken: srt or Codex code (bashy has its own containment in Go; adding a Node/Rust runtime breaks the Go/Bash# language rule); TLS-terminating credential substitution (srt `tlsTerminate`), since it puts a credential-handling MITM in the path and is not needed when the login stays with P.
- Sources: github.com/anthropics/sandbox-runtime; code.claude.com/docs/en/sandbox-environments; github.com/openai/codex.

### Design v5.1 amendment (answers the formal Codex review of v5; conductor claude-opus5.5-s561, design only)

Formal review (Codex gpt-6-sol, 12-16, input sha 90ab8ad7): REQUEST CHANGES, two items. Where v5 differs, this amendment and the steward section above govern.

**F1. One push rule, the steward's: state machine, outcomes and tests.**
States under the lease lock: `OFFERED → LAUNCHING → RUNNING → DONE → ADMITTED → PUSHING → RECONCILING → {PUSHED | PUSH_FAILED | PUSH_UNCERTAIN}`; terminal before admission: `CANCELLED | EXPIRED | FAILED`.
- *Before admission* cancel and expiry always win: no push, run teardown, `CANCELLED|EXPIRED`.
- *Admission* (`DONE → ADMITTED`) happens only after the operation record is durably written under the lock: unique operation ID, pinned remote URL, exact ref (`refs/heads/<lease branch>`), expected object ID, admission time, bounded push timeout. A failed write refuses admission. The v5 sentence "expiry cannot occur during a push" is withdrawn: the reserved time is an estimate only.
- *After admission* at most one push attempt, create-only, ended at the bounded timeout. Cancel or expiry arriving now is recorded and reported to both parties; it never extends task access and never starts another push; nobody claims a remote write was undone.
- *Reconciliation* always runs after the attempt, after a timeout, and on restart: query the pinned ref on the pinned remote. Outcome table:
  - ref = expected object → `PUSHED`;
  - ref absent AND the push definitively not accepted (remote rejection received, or the attempt provably never transmitted under a recorded fence) → `PUSH_FAILED`;
  - ref absent without definitive nonacceptance, ref with a different object, remote unreachable, or reply unread → `PUSH_UNCERTAIN`: reported to both parties with the operation ID, re-queried read-only later, never retried as a push.
- *Restart*: fence any old process (lease-lock epoch), then read-only reconciliation for every `ADMITTED`, `PUSHING` or `RECONCILING` record. A crash before transmission still never launches a push.
Stand-in tests (added to v5's list): admission refused when the record write fails; cancel before admission → no push; cancel/expiry after admission → recorded, single attempt, reconciled; push timeout → reconciled, no second attempt; restart in ADMITTED/PUSHING/RECONCILING → fenced, read-only, no push; each outcome-table row with a stand-in remote (expected object, absent+rejected, absent+unknown, other object, unreachable).

**F2. Git credential helper: the owner's sign-in used in place, per OS.**
Host Git still runs with an empty private `HOME`/`XDG_CONFIG_HOME`, `GIT_CONFIG_NOSYSTEM=1`, `GIT_CONFIG_GLOBAL=/dev/null` (NUL on Windows), no ambient config. The credential path is one explicit, trusted helper:
- Git is given `-c credential.helper=` (clears inherited helpers) then `-c credential.helper=<absolute path to bashy> circle-git-credential --lease <id>`, plus `credential.useHttpPath=true`.
- That bashy helper (host side, never task-reachable) accepts only `get` for `protocol=https`, the pinned host and the pinned repository path; anything else gets an empty answer. It runs the owner's **supported** helper and passes the request through, giving that helper only what it needs to find its own store:
  - macOS: `git-credential-osxkeychain` (login keychain, read by the helper in place; no HOME file);
  - Windows: Git Credential Manager (`git-credential-manager`, Windows Credential Manager store, in place);
  - Linux: Git Credential Manager with the Secret Service store, or `gh auth git-credential` (gh's own store, located through the owner's real HOME passed to that helper process only).
  The supported helper gets the owner's real HOME (and session variables its store needs) in its own process environment; Git and the task never do.
- Refused, with the fix named: `store` (plaintext file), `cache`, any helper not on this list, a helper binary not owned by the owner or writable by others, and a missing sign-in (names e4cd5e3f2b07).
- The credential passes helper → bashy helper → Git over pipes, in memory, for this one push; it is never written, logged, journaled or forwarded.
Added security pitfalls: helper binary substitution (absolute, owner-owned, not group/world-writable; checked before each run); helper reading ambient config (bashy clears helpers and Git config; only the supported helper gets its own environment); over-broad token scope (reported in status, fine-grained scope recommended); store exposure to the task (stores live outside the task's readable paths and the task has no direct network).
Added stand-in checks: inherited and global helpers ignored; `store`/`cache`/unknown helpers refused; requests for another host or path get no credential; the stand-in helper sees only its allowed environment; nothing credential-shaped in any log or journal.

### Design v5.2 amendment: F2 credential path without bashy touching the credential (supersedes the F2 part of v5.1)

Re-review of v5.1 (Codex gpt-6-sol, input sha 025a8501): F1 CLOSED; F2 OPEN because the v5.1 bashy helper would pass credential bytes, against v5's unchanged rule that bashy never reads the Git credential, and token-scope reporting would break the fixed-label rule. The F2 part of v5.1 is withdrawn and replaced here; v5's rule stands.
- **No bashy credential helper.** bashy only builds the Git command line and environment; credential bytes go from the owner's supported helper to Git over Git's own helper pipe and never pass through bashy.
- **Git's own isolation:** `GIT_CONFIG_NOSYSTEM=1`, `GIT_CONFIG_GLOBAL=/dev/null` (NUL on Windows), private empty `XDG_CONFIG_HOME`, `-c credential.helper=` (clears inherited helpers), `-c credential.useHttpPath=true`, the bare repo's own config only, and the explicit pinned remote URL as the only URL used. Git's `HOME` is the private empty run home, so no `~/.netrc` or other HOME file is read by Git or its HTTP layer.
- **The supported helper, set explicitly:** `-c credential.helper=!<env-assignments> <absolute helper path> <args>` using Git's `!` helper form, where the assignments give that helper process only what it needs to find its store in place (for example the owner's real HOME for `gh auth git-credential` on Linux; none for `git-credential-osxkeychain` on macOS; the user session for Git Credential Manager on Windows). Supported helpers per OS are as in v5.1 (osxkeychain; Git Credential Manager; GCM with Secret Service or `gh auth git-credential`); `store`, `cache`, unknown helpers, helpers not owned by the owner or writable by others, and a missing sign-in are refused with the fix named (missing sign-in names e4cd5e3f2b07).
- **Scope of use:** Git asks the helper only for the pinned remote's host and path, because that URL is the only one it is given; the helper reads its store in place and answers Git in memory for this one push.
- **Token scope is not inspected or reported** (bashy never sees the credential). Status keeps the fixed labels of v5 (C5/R6); guidance on fine-grained tokens lives in documentation, not in lease output.
Stand-in checks (replace v5.1's F2 checks): the Git command line and environment contain no credential and no ambient config; Git's HOME is private; inherited and global helpers ignored; `store`/`cache`/unknown helpers refused; a stand-in helper is invoked only for the pinned host and path and sees only its allowed environment; no bashy process reads or logs helper output (asserted by running the push under a bashy process that has no pipe to the helper); nothing credential-shaped in any log or journal.
