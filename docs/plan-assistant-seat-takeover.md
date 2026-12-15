# Plan: an interactive session takes over the assistant seat

Owner request, 2026-12-15. Sprint 882.

## What exists

The host's chain of command already has the link. `bashy team chain` prints
`steward`, then `assistant`, then `owner`: the steward reports to the
person's assistant, and the assistant reports to the person
(`yoke/pkg/team/chain.go`). The holder is one stored name, set with
`bashy team assign assistant --to NAME` and cleared with
`bashy team vacate assistant`. A request that the steward cannot decide
climbs to that link before it reaches the person.

## The gap

The seat is a fixed name. When a person opens an interactive session with
an agent, that agent is the one the person is talking to, yet the
steward's reports and questions still go to the stored holder, or straight
to the person when the seat is vacant. The agent in front of the person
has no way to become the assistant for as long as the session lasts.

## Change

One verb: the agent in an attended, interactive session takes over the
assistant seat. The worker chooses the spelling (for example
`bashy team take assistant`), following the existing verbs.

1. **Who may.** Only a session with a person present: the same audit-grade
   check the steward seat uses for an attended acquisition. An unattended
   or headless caller is refused, and the refusal names the command that
   works for it (`bashy team assign assistant --to NAME`, through its own
   chain).
2. **What it takes.** The seat, whoever holds it: vacant, a stored
   assistant agent, or an earlier interactive session. The latest attended
   session wins. The holder is recorded as the session instance, not the
   bare agent name, so two sessions of one vendor are told apart.
3. **What it keeps.** The previous holder is saved with the takeover. The
   seat goes back to it when the session releases the seat, ends, or stops
   answering for longer than the seat's expiry. A seat never keeps a
   holder that is gone.
4. **Who is told.** The previous holder and the steward each get one bus
   message: who holds the seat now and until when. Nobody is asked first.
5. **Rights do not change.** The assistant decides what the chain already
   lets the assistant decide. A request with a risk tag that only the
   person may allow (deploy, security, credentials, money, delete, access)
   still reaches the person. Taking the seat grants no new authority.
6. **Routing.** While the session holds the seat, a request climbing from
   the steward stops at the session's inbox, and the steward's reports go
   there too. The agent answers what is within its rights and forwards the
   rest to the person in the session, in plain words.
7. **Evident.** `bashy team chain` and `bashy team show` name the holder,
   that it is an interactive session, the previous holder and the expiry.
   Every takeover and return is one line in the team store's record.

Settings follow the usual precedence (flag, environment variable, settings
file, shipped default): whether takeover is allowed on this host (default
on) and the expiry of an idle session's hold.

## A person's own vendor session (Sprint 884)

Found when Sprint 882 was accepted: the verb refused the session it was
asked for. A person's own vendor tool is not launched by bashy, so it has
no instance record, and its commands have no terminal to type at.

1. **Identity.** Such a session is identified the way messaging already
   identifies it (`yoke/pkg/bus/adhoc.go`): from the vendor's own session
   id in the environment, or else the harness process by pid and start
   time. `take` derives that instance and registers it. The switch that
   keeps this identity off other authority-bearing verbs stays as it is;
   only this verb uses it, and only behind the attended proof below.
2. **Attended proof.** Either the typed terminal line (Sprint 882), or the
   person's own words, passed as `--on-instruction "..."` and recorded
   with the takeover, the same form `bashy approve` accepts from the
   person's assistant. Both are audit-grade and are labelled so.
3. **Who is refused.** A session bashy launched without a person (a pool
   lease, a sprint worker, a scheduled run) cannot use `--on-instruction`.
   It is told to go through its chain.
4. **Liveness.** The hold ends when the vendor session's harness process
   is gone, or at the idle expiry, whichever comes first.

## Stories

| # | Story |
|---|---|
| S1 | Takeover, return to the previous holder, the attended check, notices, help text, and the chain and show output |
| S2 | Sandbox test with a fake attended session and a fake steward: a request climbs to the session, a risk-tagged one still reaches the person, an unattended caller is refused, and the seat returns after expiry |

## Acceptance

In a sandbox home, with no real account and no person present:

- an attended session takes the seat from a stored holder; `bashy team
  chain` names the session; the previous holder and the steward each have
  one notice;
- a request the steward cannot decide is held by the session, and the
  session's answer is recorded as made on the person's behalf;
- a request tagged `deploy` is still held by the person;
- a headless caller is refused with a command it can run;
- after release, and after expiry, the seat is back with the stored
  holder.

## Not in this plan

A new seat, a new store, or any change to what an assistant may decide.
