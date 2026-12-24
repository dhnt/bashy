# One tap for one decision

Sprint 966 · 5866b8bac32f · proposal for review, design only

This extends the [remote approval design](design-remote-approval-security.md). Keep remote on after pairing, no default hold, optional machine-only rules, first-use guidance and notices. Assume the relay lies and agents share the owner's OS login.

## What happens when I say yes in chat?

Chat, a typed command and a board button can propose an answer. Open the same pending item once in **Needs you** on the trusted machine display or paired phone. Show “Deploy build 42 to production?” with the actual target, effect and choices. One tap on **Allow** or **Deny** with fresh device verification records that choice. Return a receipt to chat. Retries reopen the item or show its result.

If the machine lacks a protected prompt, offer the paired phone when permitted. Otherwise say “Still pending. Open Needs you on your trusted machine to pair a phone or enable confirmation.” On a headless machine with neither route, require attended setup on a supported console. Expiry leaves work stopped. Never suggest repeating a command or bypassing confirmation.

## Who can decide?

* **Reserved actions** (deploy, money, access) require the person for both answers. An agent can pause work or withdraw its own proposal. Neither counts as a denial. Delegation and standing rules cannot grant reserved authority. The paid-work demo uses an isolated fake verifier and simulated person, accepted only by a fake executor.
* **Ordinary work** may use a delegation confirmed by the owner in the same trusted view. Preview which waiting items it covers and why others are excluded. Bind the verified session identity and generation, scope and expiry. Recheck the current route, scope and requester at decision time. A matching grant works on eligible waiting items. Refuse self-decisions, ambiguous identities and excluded routes with the eligible next actor. Never report an ineffective grant as active.

## What the tap proves

1. A separately privileged outpost service owns the signing key, policy, device registry, pending plans and spent challenges. Protect the verifier, execution credentials and final action under the same isolation. If the OS cannot enforce this boundary, keep reserved work disabled.
2. Bootstrap at a protected local display with a person present. Pair a device-bound key by one-use scan, compare both ends and confirm locally. Pin both keys. Only trusted local confirmation can add keys or re-enable remote use. Anyone acting for the owner may disable remote use. Revocation or emergency off cancels affected challenges on receipt. Show delivery status per outpost. A silent relay cannot confirm delivery.
3. The service signs a short-lived challenge binding owner, machine, request, immutable plan digest, risk, options, nonce and expiry. A protected local prompt or independently installed phone app verifies it and renders the same signed facts, including payee and amount or access scope. Encrypt details end to end. A device key signs the exact challenge and choice after verification. A relay page cannot supply the trusted display.
4. The service checks identity, signature, freshness, revocation, policy and unchanged plan. Atomically settle once and sign the decision. Every consumer requires a signed Allow for this exact action under a pinned service key. At execution, recheck eligibility and redeem once against durable state. A crash with uncertain effect requires reconciliation. Journal both answers and notify all paired devices independently.

## Owner decisions

Approve the isolated service and trusted displays, person-only denial and no reserved delegation, and holding work where confirmation is unavailable. Confirm the fake-only demo and which desktop and phone to support first.

## Smallest build in order

Rough estimate for one desktop and one phone, excluding rollout.

1. **2 engineer-days** · Prove protected display and device verification on both. Test a hostile relay, changed plan and same-login agent. Stop if the display or key can be substituted.
2. **5–8 days** · Isolate service and executor, enforce signed decisions across all consumers. Test tampering, restart, replay, expiry and revocation.
3. **3–5 days** · Wire chat, local prompt, delegation preview and fake demo. Test both answers, self-refusal and no prompt.
4. **4–6 days** · Pair phone, confirm remotely, test loss and offline behavior. Require independent security review before enabling. **Total 14–21 engineer-days**, assuming existing device support.
