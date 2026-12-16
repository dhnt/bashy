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

## Design: who can reach the credential (draft for steward review; no code yet)

Worker claude-opus5.5-s499, 2026-12-16. Base: yoke branch `s897/78e1a04ed2be` (eadd5988).

### What the base does today
- `pkg/resources/circle_worker.go` launches the vendor CLI under `bashy contain --provider native --net deny --dir WORKSPACE --ro VENDOR --loopback PORT`, with the environment built from scratch (no HOME, no profile, no git helpers, no SSH agent).
- The child holds only a per-run random capability. Its base URL points at a loopback broker (`circle_gateway.go`) in the serving `pool-serve` process. The broker forwards a fixed set of vendor paths to fixed upstreams and a create-only push of the one assigned branch to the one origin. It adds `BASHY_CIRCLE_<VENDOR>_KEY` / `BASHY_CIRCLE_GIT_TOKEN` itself.
- Local pool workers ("booths", `pkg/weave/booth.go` `boothSeedAgentDirs`) do the opposite. They **copy** the login files (`auth.json`, `.credentials.json`, `oauth_creds.json` …) into the worker's private HOME, or share the keychain identity (claude on macOS). A local pool worker can read its owner's refresh token today.

### Rejected: let the vendor CLI read the sign-in inside the container
Seeding the worker config directory into the contained child, as booths do, fails on two rules:
1. **Network.** A subscription CLI talks to its vendor's own hosts (login refresh plus a subscription backend). That needs egress beyond the single loopback port, which is weaker network confinement than the base has. The rules forbid it.
2. **Exfiltration through the only output.** A child that can read the token can commit it to the review branch the broker pushes. In the cross-owner case that branch lands in the other member's repository. The serving owner's sign-in has then left the run.
3. Rotating refresh tokens (codex, agy) make a copied login unsafe even for one owner: a refresh in the copy can invalidate the owner's original.

### Proposed: the broker holds the subscription sign-in (brokered subscription)
The confinement and the child side stay exactly as they are (`--net deny`, one loopback port, a per-run capability). Only the broker's credential source changes:
- **Model traffic.** On each forwarded request the broker reads the serving owner's existing sign-in for that tool from the tool's own store: the same source the local subscription worker contract uses, i.e. `fleet.PrepareWorkerEnv` config dir, `auth.token_ref` vault ref, or the OS keychain entry. It refreshes the token in the broker process if needed and sets the vendor's subscription auth header on the request to the tool's **subscription** upstream. The child is still configured in API-key mode against the broker, with the capability as its "key". Nothing of the sign-in is written into the workspace, the environment or argv.
- **Git.** The broker takes the serving owner's GitHub sign-in when the lease starts, from the GitHub CLI login or the git credential helper for that origin's host, and keeps it in memory. It is used only by the existing create-only receive-pack rule. `BASHY_CIRCLE_GIT_TOKEN` stays as an explicit override.
- **Before offer and launch.** `CheckCircleBinding` runs `fleet.ProbeWorker` (the tool's declared status check) in place of the env-key test. No sign-in means **refused**, with the fix named as the remote sign-in verb (e4cd5e3f2b07), e.g. `bashy … sign-in <tool> --on <outpost>`. The offer is withheld the same way.
- **Explicit key option.** Where a tool has no subscription login (the GLM coding plan is key-based), the existing `BASHY_CIRCLE_<VENDOR>_KEY` path stays, chosen per tool by the asset, never as a silent fallback for a subscription tool.
- **Quota and stop rules.** Leased work runs inside the serving owner's subscription window. The broker classifies 429/plan-limit replies as `WorkerPlanLimit` (the existing `cligw` classifier) and ends the run with that state reported to the requester. No key fallback (a metered spend) happens without the serving owner's explicit per-tool key option.

### Case 1: same owner on both outposts
Who can reach the credential: the serving `pool-serve` process (the owner's own process, the same OS user as the owner's local pool workers) and nothing else. The contained child cannot read it and cannot reach the vendor except through the broker's fixed paths. This is **stricter** than the owner's own local pool workers today (booths copy the login into the worker HOME), so it is acceptable on the existing trust: the same owner already lets those workers hold the sign-in.

### Case 2: another member's task (different owner)
Who can reach the credential: again only the serving owner's broker. The requesting member's task:
- **cannot read it**: no file, env, argv or header path into the container. The broker strips inbound auth headers and sets its own.
- **can use it only through the lease**: the capability is random per run. The listener closes when the run ends (`closeProxy` on wait), so use ends with the leased run. Paths and upstreams are fixed, so the task cannot point the sign-in at another API, another model endpoint family or another repository.
- **can consume the serving owner's quota during the run**: bounded by the approved lease (the owner's approve rule plus a decision on that request) and the stop rules above. This is the same exposure the owner accepts when approving a brokered-key run today.
- **git**: the serving owner's GitHub identity can only create the one assigned branch on the requester's origin. If the serving owner has no write access there, the push is refused with the fix named: grant collaborator, or have the requester supply a fork origin.

This case is shown, so it is allowed under brokered subscription. Where a tool's subscription cannot be brokered (below), case 2 is **refused** for that tool. The fix names the explicit key option or another binding, and the gap is filed. Case 1 for such a tool is also refused rather than weakened, since the non-brokered route breaks the network rule.

### Per-tool feasibility (to prove with stand-ins first, then one live check)
| tool | subscription upstream the broker would set | status |
|---|---|---|
| codex | ChatGPT sign-in: bearer access token + account header to the codex subscription backend; child keeps `OPENAI_BASE_URL`→broker | first target; the owner's 12-15 codex sign-in is the live check |
| claude | subscription OAuth token as bearer (oauth beta header) to the messages API; the token is read from the config dir or keychain | second; same broker path shape as today |
| agy | Gemini OAuth uses the code-assist backend, a different wire from the API-key paths the child speaks | not brokerable without translation; refuse with fix, file gap |
| muse | unknown subscription wire | refuse with fix until shown; file gap |
| opencode | key-based plan | explicit key option (unchanged) |

### Risks / questions for the steward
- **Vendor terms.** Using a subscription token from a broker (the vendor's own CLI makes the request; the broker only adds the auth header) must be checked against each vendor's terms before the live step. This is an owner/policy question, not decided here.
- **Upstream wire changes.** Subscription backends are less stable than public APIs. A broker mismatch must fail closed with the tool named, never fall back to a key.
- **Keychain reads (macOS claude).** The broker reads the keychain as the owner. A headless serving host may need the keychain unlocked; otherwise refuse with the sign-in fix.

### Acceptance mapping
- Sandbox, stand-in tools: a stand-in sign-in store plus a stand-in upstream assert that (a) the run starts with no `*_KEY` set and the upstream sees the stand-in subscription token; (b) the child environment, argv, workspace and the pushed branch contain neither token; (c) no sign-in means refusal naming e4cd5e3f2b07; (d) cross-owner: the capability dies at run end (a request after release returns 403) and a foreign path or host is refused.
- Live (after steward go, gate/native slots requested from steward): a worker leased from the dev box runs on another owner outpost on its 12-15 codex sign-in, with no API key configured.
