# Plan: a fixed roster of named team members, and rooms that answer

Owner direction, 2026-12-16. Sprint 912.

## What prompted it

In a room on the dev box, with the owner joining from a browser and from
two vendor assistants, two things did not work well:

- **Identity was confusing.** One room showed `agy-gemini4-carbon`,
  `codex-gpt6.3-astra`, `claude@<profile id>`, `chatgpt@<profile id>` and
  the owner's login; elsewhere the same agents appear as pool session
  names, instance ids, or a nickname in brackets.
- **It was slow.** A reply took a minute or more.

The owner: a fixed roster solves much of the identity problem and gives
each member permanent memory and context. Agents and owners can add,
remove or rename a member at any time; the id stays, and so does the
memory, unless the owner asks to clear it (a soft clear, such as a marker).

## Inventory (inspected 2026-12-16)

| Need | What exists | Gap |
|---|---|---|
| A human name for an agent | the agent record has `nick` (name used in conversation), `display`, `aliases` | shown inconsistently; "a nickname is an alias for a binding, not an identity of its own" (`bashy agent add --help`) |
| Role | `role.scope`, `role.allowed_tools` on the record; team role templates and the chain of command (`bashy team`) | no roster view of who is on the team |
| Add, change, remove | `bashy agent add, set, edit, show, retire, unretire, rm` | this is the rod; nothing to add |
| A stable identity under the name | the record is keyed by its canonical `name`; no separate id found in the schema | a rename changes the key |
| Several members on one tool and model | two names may bind the same tool and model | they resolve to one capability row and are not treated as two members |
| Memory | opt-in memory collections in a named db target (`bashy kb memory`); `kb forget` hides with a marker and deletes nothing | none per member; no soft clear per member |
| Roster across outposts | an organization catalog ring with `agent sync` | not used as a team roster |
| A person through an assistant | posts are stored as `product@profile id` with the assistant's client | shown raw |
| Answer one member | the room has an `address` call beside `round` | the page and the gateway post use neither; a person's post starts no turn |
| Warm seats, live stream | the pool keeps seats warm when set; the room has a live stream | rooms start each turn cold and show nothing until done |

## Design, just enough

**A member is a named seat with an id.**

- The record gains a stable `id`, assigned once. Everything that must
  survive a rename (mail, claims, memory, history, the ladder) is keyed by
  it. `name`, `nick`, `display` and `aliases` can change at any time.
- The name people and agents use is the `nick`: Alice, Bob, John. It is
  what every surface shows first, with role and vendor as a small label:
  "Bob · reviewer · Codex".
- Two members may run on the same tool and model and are still two
  members. Changing a member's model does not change who they are.
- A member is unique within its outpost. Across outposts the address is
  the name at the outpost; the id is behind it. No new identity scheme:
  id, slug and path name, as every entity has.

**The roster.** One list per outpost, grouped by team, rolled up per
organization through the existing catalog: name, role, model, home
outpost, state. It is read with one verb and changed with the agent verbs
that exist. Removing a member retires it (the id and memory stay);
un-retiring brings it back.

**Memory by id.** Each member has its own memory collection, created with
the member and keyed by the id. The owner can clear it softly: a marker
with a time, after which recall ignores what is older. Nothing is deleted;
the owner can remove the marker. An agent cannot clear another member's
memory, or its own, without the owner's go.

**One member, many rooms.** Each room gets its own running session of the
member; the name is the same in all.

**The person is one participant, wherever they join from** (owner,
2026-12-16). The page on the outpost, a terminal, Duet, dots, a phone or a
browser: one person, one entry, shown by their name with the channel as a
note: "Qiang (via Duet)". The person's name and nickname come from their
profile and can be changed at any time from the command line and over MCP
(`bashy profile set` exists for the card). The email is the account's
identity and is not changed that way. Every other field of a person and of
a member can be added, removed or updated by the same verbs; only the id
(and for a person the email) is fixed. Session, pool and instance names
never appear as names; they are in a details view.

**Two kinds of identity, decided by who started it** (owner, 2026-12-16).
Started by the person: it is the person, whatever the tool, surface or
device, with the tool as a channel note; a seat that session holds is a
role, not another name. Started by the dispatcher: a roster member's name.
bashy decides which from the process tree (a dispatcher launch above the
caller, or an attended harness with none), not from environment variables,
and for remote assistants from the signed-in account. Details and tests:
story `ea4b5a1d910e`.

**Rooms that answer.**

- A message to `@Bob` gets Bob, through the room's address call; a message
  to everyone gets everyone, in parallel.
- A person's message starts the turn at once, from the page and from an
  assistant alike.
- Seated members stay warm while the room is open.
- The reply appears as it is written.

## Stories

| # | Story | Size note |
|---|---|---|
| S1 | The stable member id: assigned once, kept through rename, retire and model change; the list of everything keyed by name today, each moved to the id or shown to be safe | inventory first, like the status states |
| S2 | The roster verb and the display rule: nick first with role and vendor label, the person with their channel, no session names; applied to rooms, sprint cards and status | reads existing records |
| S3 | Memory per member by id, with the owner's soft clear and its undo | reuses memory collections and the forget marker |
| S4 | Rooms answer: address one or all, a person's message starts the turn, the participant list is complete, from the page and from an assistant | closes defect `54f4777e2c02` |
| S5 | Rooms are quick: warm seats while a room is open, parallel turns, the reply streamed | after S4; measured before and after |

Order: S4 and S1 first (they are what was felt), then S2, S3, S5.

## Acceptance

Automated sandbox tests with stand-in agents, no person: a member renamed
keeps its id, mail and memory; two members on one model sit in two rooms
and are told apart everywhere; a soft clear hides older memory and its
undo restores it; `@name` gets one reply and a message to all gets all;
a person's post through a stand-in assistant starts the turn and is shown
as the person with the channel. For S5, the time from a person's message
to the first reply text is recorded before and after.

## Not in this plan

A new identity scheme, hub-side storage of member memory, or roles beyond
the templates that exist.
