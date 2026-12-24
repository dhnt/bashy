# Design: security of a person's approval given through a vendor assistant

> **Update approved 2026-12-23.** [One tap for one decision](design-one-tap-approval.md) supersedes the confirmation and delivery rules below. Browsers and assistants can open a request. Only a protected prompt or paired app can take the answer.

Owner question, 2026-12-16. Story `6571a4450693`, Sprint 898.

A person answers a person-only request (deploy, spend, access) from the
Needs-you entry, on their machine or from a phone, through a third-party
vendor assistant. This page lists what can go wrong and what prevents it.
It is the acceptance basis for the story.

## Who is trusted with what

| Party | Trusted for | Not trusted for |
|---|---|---|
| The person's outpost | holding the pending request, verifying the answer, running the plan | |
| The person's own device (phone, laptop) | proving the person is present and agrees | |
| The vendor assistant (a model run by a third party) | showing the request, opening the confirmation | **giving the answer** |
| The hub | carrying messages | content, identity, order, or the answer |
| The agent that raised the request | stating what it wants | describing it honestly |

## The one rule everything rests on

**A tool call is never an approval.** The assistant is an agent. What it
sends is an agent's act, whoever asked it. The answer is a signature made
on the person's device after the device has checked the person (finger,
face or code), over the exact request. The assistant can show the request
and open the confirmation; it cannot produce the signature.

## Concerns and what prevents each

| # | Concern | How it would happen | Prevention |
|---|---|---|---|
| 1 | The assistant is talked into approving | text it reads (a sprint title, a request written by a worker, a web page) tells it to allow; or it simply misunderstands the person | the rule above: no gateway tool can allow a person-only request; the gateway table lists approve decisions as never; tested with an assistant that tries |
| 2 | The requester misdescribes the plan | "deploy docs" in the title, something else in the command | the summary the person sees is produced by bashy from the plan itself (command, target, effect, risk), with the requester's words shown second and marked as theirs; the signature covers the plan's digest |
| 3 | The hub forges, replays or alters an answer | a compromised hub sends "allowed" | the outpost verifies the device signature against a key it holds itself; the signed challenge is made by the outpost, single use, short lived, bound to the request id and plan digest |
| 4 | The hub shows the person one plan and has them sign another | the confirmation page comes through the hub | the outpost accepts an answer only for a request that is pending on it, so a hub cannot invent one; it must be paired with a misleading request raised on the outpost. Against that pair: a notice on every device of the person whenever something is allowed, and two settings a cautious person can turn on (a hold on deploy-risk plans, machine-only per kind of risk) |
| 5 | A key that is not the person's gets enrolled | the hub registers its own key | a device key is enrolled only from the outpost, with the person at it (a code shown on the machine, scanned by the phone); the public key lives on the outpost; the hub's word about keys is never used |
| 6 | The vendor account is taken over | someone signs in as the person at the vendor | that gives the connector's rights (reading, and steering behind confirmation), never approval: the device key is not in the vendor account |
| 7 | A lost or borrowed phone | someone else holds the device | the device checks the person each time; a key is revoked from any outpost and the revocation is honoured at once |
| 8 | A look-alike page asks for the tap | a link in a message or from the assistant | device keys are bound to the real site and do nothing on another; approvals are opened only from Needs-you |
| 9 | Tapping without reading | many requests, or an attacker floods them | few person-only requests by design (technical questions never reach the person); one request per confirmation, no "allow all" for deploy, spend or access; a rate limit on requests per agent |
| 10 | The vendor sees the details | request text passes through the vendor's servers | the assistant gets the summary only; secrets and full arguments stay on the outpost and the confirmation page |
| 11 | The hub withholds | answers never arrive | nothing runs; the machine route still works; the request expires to its default (hold) |
| 12 | Nobody can tell afterwards | dispute about who allowed what | the outpost keeps the signed answer: which device, which request, which digest, when; shown in the journal |
| 13 | Another member's request | a request addressed to one owner reaches another | an answer verifies only against the keys of the person the request is for |

## What stays impossible

- An agent session answering a person-only request, on instruction or not.
- A standing rule that allows deploy, spend above the limit, or access.
- An approval that outlives its plan: a changed plan needs a new answer.

## Decision on the default (owner, 2026-12-16)

Weighed: an outpost that is taken over makes approvals irrelevant, so
remote approval adds nothing there. A hub that is taken over gains no
approval power as long as the outpost checks the device signature itself.
What remains is the narrow pair in row 4. Against it stands the cost of not
having remote approval: work stalls for hours waiting for the person.

So: **remote approval is on by default for every kind of request, with no
hold.** The device signature, enrolment at the outpost, bashy's own summary
and the notice on every device are always on and are not settings.

## Settings (per person)

| Setting | Default | Change |
|---|---|---|
| Answer from a phone or a vendor assistant | on | off in one step, from anywhere |
| Hold on deploy-risk plans (minutes to cancel) | off | on or off |
| Machine-only, per kind of risk (deploy, spend, access) | off | on or off |

Turning remote approval **off** is one step from anywhere: a tap on the
Needs-you page, or one sentence to the assistant. Turning it **back on**
is done at an outpost with the person present, the same way a device is
enrolled. So a stolen session can only make things stricter.

## First use (being responsible to the people who use it)

The first time a person enrols a device, and again the first time they
answer a request remotely, they see one short notice in plain words:

- what this is: you can now allow deploys, spending and access from this
  device;
- what protects it: only this device, after it has checked you, can
  answer; the hub and the assistant cannot;
- what it cannot protect against: someone holding your unlocked device,
  and a misleading request you allow without reading;
- how to turn it off, in one step, and how to turn it back on at your
  machine;
- the two stricter settings and where they are.

The notice is shown once per device and stays reachable from the
Needs-you page and by asking the assistant. The same text ships in the kb.

## How the outpost checks (the outpost guard)

Enrolment, once per device, with the person at the outpost:

1. The outpost shows a code on its own screen (terminal or tray). The
   code carries a one-time secret that never passes through the hub.
2. The person scans it with the phone. The phone creates a device key
   (a passkey): the private half never leaves the phone's secure store.
3. The phone sends the public half back through the hub, sealed with the
   one-time secret. The outpost opens the seal, so it knows the key came
   from the device that saw its screen, and stores the public key locally.

Each request:

1. An agent raises a person-only request. The outpost records it as
   pending with the plan and the plan's digest.
2. The outpost makes a challenge: the request id, the plan digest, a
   random number and an expiry time, and sends it out with bashy's own
   summary of the plan.
3. The person opens it from Needs-you and confirms. The phone checks the
   person (finger, face or code) and signs the challenge.
4. The signed answer comes back through the hub. The outpost checks, all
   on its own: the signature against the stored public key; that the
   device says it checked the person; that the challenge is the one it
   issued, unexpired and not used before; that the request is still
   pending and its plan digest unchanged; that the key is not revoked and
   belongs to the person the request is for.
5. Only then is the request allowed, the signed answer kept in the
   journal, and the notice sent to the person's devices. Any failed check
   refuses, records why, and tells the person.

The outpost never asks the hub who the person is or which keys are theirs.
The code path that allows a person-only request has two entries only: this
check, and the person at the machine. An agent session has neither.

## Validation

Sandbox, with a stand-in device key, a stand-in presence check and a
hostile stand-in hub and assistant. Each row is a named test that must be
refused or pass as stated:

| Test | Expected |
|---|---|
| assistant calls any tool to allow a person-only request | refused, fix names Needs-you |
| request title contradicts its plan | the person's view shows the plan's own facts |
| hub sends "allowed" with no signature, a wrong key, or an old signature | refused |
| signature for plan A presented after the plan changed | refused |
| hub enrols a key | refused |
| revoked key | refused |
| second use of one signature | refused |
| request addressed to another person | refused |
| with the hold turned on, a deploy-risk plan cancelled within it | does not run |
| remote approval turned off from a phone | the next remote answer is refused; turning it on from a phone is refused |
| first enrolment and first remote answer | the notice is shown once, and is reachable afterwards |
| a public key arriving without the outpost's one-time seal | not enrolled |
| one honest confirmation, from the machine and from the phone | runs once |

Before the feature is on by default: a security review by a reviewer from a
different vendor than the implementer, with the hub assumed hostile.

## Known limit

A hostile hub and a hostile agent on the outpost, acting together, can put
a misleading confirmation in front of the person. The notice on every device
tells the person afterwards; the hold and the machine-only setting, when
turned on, reduce it further. None removes it. A person who wants none of
it turns remote approval off, or sets deploy to machine-only.

## A lost or stolen phone that can be unlocked (owner question, 2026-12-16)

This threat is real and is not removed. Someone who holds the phone and
can pass its check (knows the code, or forces the person's finger or face)
can answer as the person. With the vendor assistant on the same phone they
can also ask an agent to raise a request and then allow it. That is the
same exposure as the person's banking and vendor accounts on that phone.

What limits it:

| Measure | Effect |
|---|---|
| The device checks the person for every answer | a phone found unlocked is not enough; the code or the body is needed each time |
| Emergency off without the phone | remote approval is turned off from any other signed-in device, or by asking any agent on any of the person's outposts; turning off needs no signature because it only makes things stricter |
| Revoke the lost device's key | from any outpost; honoured at once, pending challenges for that key die |
| Notice on a second channel | each allowed request is also announced on the person's other devices and by mail, so a theft is seen even when the phone is gone |
| The phone maker's own protection | remote lock and erase; the first-use notice recommends turning on the maker's stolen-device protection |
| Optional settings | a daily limit on remote answers; machine-only for access and for spending above a limit |

Added to the validation table: a revoked key is refused within seconds on
every outpost; emergency off from a second device works with the first
device absent; the second-channel notice is sent for every allowed request.
