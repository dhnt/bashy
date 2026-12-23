# Named command profiles for restricted Bashy sessions

Sprint 960 extends the isolated MCP experiment in S945.41 (097ae7f3).
It has its own delivery and review cycle. Sprint 945 can continue independently.

## Trust boundary

A supervisor chooses a profile by name and an absolute workspace before a
session starts. A trusted store holds one JSON command list per name. An
empty list grants nothing. Missing, malformed, conflicting and unknown
entries stop launch. Management commands stay outside the participant
registry. Use a dedicated workspace separate from configuration and secrets.

## Minimum delivery

A supervisor can define an exact command list, use it for one real agent
launch and delegate a narrower task. The child must inherit the workspace
and lose access when its grant or an ancestor is revoked. Verify each
promised behavior with an executable assertion. A saved-list comparison
and a simulated parent alone do not establish a working delegation.

Use one representative supported route for the full task. Reject other
routes before starting a participant unless their controls are verified.
Additional clients, profile libraries and command adapters can be added as
needed. Each new route must pass the same checks before it is enabled.

Demonstrate extension without rebuilding Bashy. Create navigation with
ls, cd and pwd, then create inspect with pwd and cat through the same
profile interface. For both profiles, compare discovery with the exact
list, exercise allowed operations and verify a denied write leaves no
file. These are independent profiles. A navigation session cannot delegate
inspect because it would gain cat.

## Acceptance

| Story | Owner | Test |
|---|---|---|
| NP.1 | AGY | Add, list, show, update and remove. Reject invalid entries and duplicate creates. A session cannot acquire new commands from edits. A detected change disables the session. |
| NP.2 | Muse | Feed the same literal requests to a restricted shell and MCP. Navigation permits only ls, cd and pwd. No script interpreter or generic dispatcher. |
| NP.3 | GLM via OpenCode | Resolve the binding at launch. Refuse child expansion, root changes, stale grants, unsupported clients and native tools outside the policy. |

The restricted shell accepts a JSON argument array per line. This preserves
literal arguments including spaces. A successful call returns output.
A refusal returns an error and must leave state unchanged. Test independent
sessions, traversal, symlinks, read/write separation and rollback. Preserve
the ordinary unprofiled shell and MCP routes. A launch profile alone cannot
control a provider native tool. Require independent evidence before claiming
end-to-end confinement. No installed changes or production rollout here.

## Launch and revocation review

| Story | Owner | Evidence required |
|---|---|---|
| NP.4 | Gemini Neon | Check the grant and all ancestors before an operation. Exercise changes and removals in live sessions. |
| NP.5 | Muse | Document vendor controls, independently verify the effective tool list and test denials. Block unverified routes. |
| NP.6 | Muse Ember | Review the implementation separately from the authors and verify fixes. |

A parent passes an open workspace handle to its child. A child may only
narrow a live grant. A comparison of saved lists cannot authorize a launch.
The initial tool list is an upper bound. A session must never gain tools
from changes to the store.

### Vendor admission

The installed CLI help shows AGY terminal sandboxing and Muse permission
profiles. The OpenCode worker runs under a read-only request. None of these
observations establishes exact control over native tool discovery, execution
and nested launches. Leave each vendor route unsupported until verified.

For each client version, record the exact configuration and native and MCP
tool inventories. Use an isolated disposable workspace with synthetic files
and a local network recorder. Verify allowed operations first. Then exercise
an unlisted command, an out-of-root read, an unapproved write, a network
request and a nested launch. Verify refusal and unchanged fixtures from
outside the client. Repeat with an empty list and after revocation. Any
unverified path or unexpected effect blocks admission.

## Verification at Bashy 512d1e5e

The focused Go tests passed for profile management, child binding, grant
validation, shell and MCP. The compiled binary exposed only ls, cd and pwd
for navigation. Both interfaces refused further operations after observing
an empty replacement list, including after the original list returned.
An edit reversed between two checks can go unseen. Stop the process for
immediate revocation.

Muse Ember reviewed the revised shell and MCP code independently. The
remaining work is to bind grants in actual agent and delegation launchers
and demonstrate native client enforcement. The internal grant tests cover
parent and child policy only.
