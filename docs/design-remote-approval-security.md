# Design: security of a person's approval given through a vendor assistant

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
| 4 | The hub shows the person one plan and has them sign another | the confirmation page comes through the hub | the outpost accepts an answer only for a request that is pending on it, so a hub cannot invent one; it must be paired with an agent on the outpost that raised a harmful request. Against that pair: notice on every device of the person when something is allowed, a hold of a few minutes on deploy-risk plans in which the person can cancel, and a per-risk setting that keeps a kind machine-only |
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

## Settings (per person)

Per kind of risk: answer from anywhere, or from the machine only. Shipped
default: remote answers allowed, with the hold on deploy-risk plans.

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
| deploy-risk plan cancelled within the hold | does not run |
| one honest confirmation, from the machine and from the phone | runs once |

Before the feature is on by default: a security review by a reviewer from a
different vendor than the implementer, with the hub assumed hostile.

## Known limit

A hostile hub and a hostile agent on the outpost, acting together, can put
a misleading confirmation in front of the person. The hold, the notice on
every device and the machine-only setting reduce that; they do not remove
it. A person who wants none of it sets deploy to machine-only.
