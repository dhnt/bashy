# One tap for one decision

Sprint 966 · 5866b8bac32f · approved by the owner on 2026-12-23

**Design approval only.** Only the small proof in step 1 may be planned next, in a later sprint. Ask the owner again and wait for permission before starting it. Steps 2–4 require a new owner decision after the proof.

## What changes from [16 December](design-remote-approval-security.md)?

**You lose the ability to answer in a browser or inside an assistant.** Either can open the request. Only a protected machine prompt or an installed, paired phone app can show the final facts and take your tap. This removes the relay's control over what you confirm.

**You keep** one confirmation per item, remote use on after pairing, no default hold, optional machine-only rules, first-use guidance and device notices. Emergency off and revocation take effect on receipt. Show acknowledgements per outpost. A silent relay can delay them or notices indefinitely.

## Owner decisions

1. Require the protected prompt or paired app, even if work must wait? **Yes.**
2. Reserve both Allow and Deny for the person, even with delegation? **Yes.**
3. Permit delegation only for work safe for any local agent to decide? **Yes.**
4. Require a separate service and move execution credentials under it? **Yes, in principle.** Where a typed password can elevate the login, reserved approvals stay off. The small proof must test whether a captured password permits elevation.
5. Use a simulated person only in the isolated paid-work demo? **Yes.**

## When I say yes in chat

A chat reply, typed command or board button proposes the choice and opens **Needs you**. Show who asked, when, the actual effect and target, including amount and payee or access scope. One tap with fresh verification records the choice and returns a receipt. Reopen retries by request ID and plan digest. Warn about similar pending items and rate-limit each agent.

If local confirmation is unavailable, offer a permitted paired phone. Otherwise show “Still pending. Use the protected console to set up confirmation.” A headless machine without either route must wait for attended setup. Expiry leaves work stopped.

## What enforces the answer

Assume a hostile relay and agents sharing the owner's login.

* **Isolation.** A separate OS service owns its key, policy, plans, registry, decision history and executor. Keep reserved work off if the login can alter them or elevate without fresh human verification. Reserve installation, configuration and updates for the person. Accept only packages signed outside agent control. Use a protected fingerprint, face or hardware key check on desktop. A typed account password never suffices.
* **Pairing.** At the protected console, scan a one-use code, compare a value derived from both keys on both displays, confirm locally and pin both keys. Require device-bound signing with fresh verification. Only local confirmation adds keys or restores remote use. An agent may request emergency off.
* **Plan.** Before asking, the service freezes artifact, script, configuration, arguments, environment, resolved target and every other effect-determining input in its own store. Hash those bytes. Run only that copy. Reject plans with unfixable inputs. The service classifies risk. Requester labels can only raise it. Unknown risk is reserved, as are deploy, money and access.
* **Confirmation.** The service signs owner, machine, requesting session, time, request ID, digest, effect summary, risk, choices, nonce and expiry. Encrypt device traffic end to end. The trusted display verifies and renders these facts. The device signs the exact challenge and choice.
* **Execution.** Check both identities, signatures, policy, revocation, freshness and unchanged pending plan. Settle once and journal the signed decision. Every consumer requires the service's signed Allow for that action with a short execution deadline. Recheck eligibility and atomically redeem once before execution. Reconcile uncertain outcomes before retrying. A restore voids pending challenges and unused Allows.

Agents may pause or withdraw their own work. Neither settles a reserved request. For ordinary delegation, show which waiting items qualify and explain exclusions before the owner confirms. Recheck route, scope, expiry and session generation on use. Apply matching grants to waiting items. Refuse self-decisions and name the eligible next actor. Warn that session checks prevent mistakes only. Any agent sharing this login could use the grant.

## Smallest build in order

1. **Small proof** · One desktop and phone. Test silent elevation, captured passwords, imitation, overlays, synthetic input and key substitution. Stop if isolation fails.
2. **Largest** · Isolate execution, rotate and move credentials, enforce signatures everywhere. Test changed inputs, races, expiry, replay and restore.
3. **Medium** · Connect chat and local confirmation. Test delegation and missing prompts. Give the demo a separate root key, decision type and fake executor.
4. **Large** · Pair phones. Test relay tampering, offline operation and revocation. Require independent security review before enabling.
