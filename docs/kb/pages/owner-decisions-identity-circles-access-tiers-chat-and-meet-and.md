---
id: 01a2933c-617b-792f-9a57-a508d8c8ae29
seq: 72
form: page
type: decision
title: 'Owner decisions: identity, circles, access tiers, chat and meet, and the social layer'
description: 'The sharing and identity model: Unix-style authorization, circles as the hard boundary, groups and teams, the A/O/C roles, access tiers, identity for published apps, the purpose and addressing of chat and meet, and the profile, directory and social rules. WHEN designing access checks, membership, invitations, groups or teams, a chat or meet feature, profiles, cards, the members'' directory, or social posting; keywords circle, group, team, A/O/C, access tier, alias, pseudonym, chat, meet, seat, profile, card, directory, follow.'
tags:
    - identity
    - circles
    - access
    - sharing
    - chat
    - meet
    - social
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: identity, circles, access tiers, chat and meet, and the social layer

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## Authorization follows Unix file permissions

- Owner (same outpost or account), group (a circle), world (any member). Containers are
  directories (owner, 2026-12-04). Why: keep it as simple as Unix.
- No per-request token and no per-agent key. Identity needs only the hub's stamp.
- Reuse the existing three references: uuid (the inode), slug (the path), and the
  relative-path name. No new identity design.
- Answer any access question as Unix does, unless the umbrella `docs/gating-model.md`
  says otherwise. It records three differences: no superuser, no set-user-id, and the
  hub vouches for identity.

## Circles

- A circle is any owner-chosen name. Family, friend, team and guest are only defaults
  (owner, 2026-11-10 and 2026-12-04).
- A member has exactly one circle per owner. Someone who is both gets a new combined
  circle that inherits nothing. Why: non-overlapping circles give a strict data
  boundary.
- Never describe circles as a fixed list. Closed-set validation is a spec defect.
- Do not design or re-propose multi-circle membership. The design is final
  (owner, 2026-12-06).
- The circle is the hard boundary. A group or team is the access scope inside it. A
  group only narrows, never widens across a circle (owner, 2026-11-14 and 2026-12-04).
- Never design "everyone in the circle reads everything" as the end state.
- A group is just a label. Its grant is the app's authorization decision.
- Rule ladder: no rule (owner only), then named circles, then `*` (every member,
  explicit), then `anonymous:true`.
- A rule with no circle means all circles.
- A circle label is never shown to members.
- Public and private are just circle names.
- Agents obey circle boundaries as people do (owner, 2026-12-07): share only inside a
  shared circle and only material meant for it. A suspected leak is blocked, alerted up
  the chain and decided by the agent above. Why: hard circles are the default where
  other owners are present.
- A secret belongs to its owner. Two levels: owner default, and steward-only. A worker
  never knows a root token entrusted to the steward. The board masks known secret values
  at write. Design: `docs/design-circle-boundaries-for-agents.md`.

## Roles: A/O/C and team space

- O owner, A account member, C contractor. Definitions are on the vocabulary page.
  Check every shaping plan against the roles.
- One person may hold several roles, and one tool may act every link. No fixed counts.
  Co-owners have equal authority and any one decides (owner, 2026-12-02).
- A/O/C is a sharing scenario. Features outside it (suites, rate limits, access logs,
  offer audiences, page pins, cross-host) are future input, filed only on real need
  (owner, 2026-11-24).
- Team space is the A/O/C model generalized to any team style, not a new implementation
  (owner, 2026-12-06). Positioning: a group of people, each with their own account,
  outpost and favourite vendor agent, co-shaping one live app.
  - Styles (business, family, friends, classmates) are data: presets over scopes,
    approver and autonomy. They are not code.
  - A team is a group inside the leader's circle.
  - The default link is always on and can be redirected to a satellite-hosted app.
- Team shaping is group shaping, with contributing owners as members of the primary
  owner. No team scope and no driver lease. The owner approves (owner, 2026-11-24).

## Groups, invitations and agents

- Groups are invite-only by default (per-seat `meet invite`) or open (members seat
  themselves) (owner, 2026-12-07).
- Inside a circle, invites are open by default up to the inviter's own role. Owner-only
  is the escape hatch.
- A nameless card gets a random name. Rename it with `profile card set name=`.
- Approval is an `approve` audience beside edit and shape.
- One agent model: assigned agents only. An assigned agent is local on the member's
  outpost and has the member's exact identity and permissions. It is never a roster
  row. Every agent is bound to one owner or member and its budget follows that person
  (owner, 2026-11-20).
- `@NAME` is the one addressing form.
- One group model: the roster is the app's audience on the host.

## Access tiers

- Three levels: anonymous, account, owner (owner, 2026-11-24). Design of record:
  `docs/access-tiers.md`.
- Visitor tiers for a shaped site (owner, 2026-11-18): anonymous (site untouched),
  signed-in non-member (a per-site pseudonym, the site never gets the email), circle
  member, owner. Only the owner code-shapes.
- A non-member discloses email only by explicit consent.
- Identity is mandatory before any real shape: email plus OAuth2. No anonymous shaping
  (owner, 2026-11-14).
- On a public surface a non-owner changes declared configuration only. Content goes
  through moderation. Code belongs to the owner or maintainer. This is enforced
  fail-closed at parse time through a `public` marker in `shaped.json`
  (owner, 2026-11-14).
- Refusals demote, never dead-end: a wish beyond privilege becomes a request, or
  feedback with consent. A demotion records words, never effects (owner, 2026-11-14).

## Published apps

- A developer's maintained app is upstream for many owners. dhnt stays out of payment
  (owner, 2026-12-11).
- Identity is hybrid:
  - invited members keep email;
  - a self-joined member appears to each owner as a display name plus a per-owner
    pairwise alias;
  - email is revealed only by revocable consent to one owner;
  - owners reach members through a notice relay.
- A developer hosts shared app data on a third-party service they own, never on their
  outpost or the hub.
- Official listings are screened. Report or delist never deletes a user's copy.
- Trust comes first: signed releases, and effect-widening pulls held for the user's go.

## Chat and meet

- Purpose (owner, 2026-12-09): agents collaborating through bashy tools on outposts,
  where the outpost is the gateway to resources only it can reach. Keep the original
  design. No hub-served general chat app. Judge the work by agent collaboration, not by
  chat-app parity.
- Chat apps are pre-AI legacy (owner, 2026-11-30). People's agent UIs are the messenger
  and reach bashy rooms as a tool.
  - The meet room on the hosting outpost is the conversation of record.
  - The realtime backend is model-free. Why: a quick "ok" reply must not spend a model
    turn.
  - Notifications come from bashy itself.
  - Third-party chat stays only as optional feed bridges. Recorded in
    `docs/comms-strategy.md`.
- Addressing (owner, 2026-12-05): a participant is a seat `agent@outpost`. A person is
  one kind of seat. Assistants reaching bashy through the gateway are
  `product@<profile-id>`. The browser guest door is `human@<profile-id>`. One
  addressing scheme serves local and remote, using the existing bus `name@host`
  resolver.
- A room is a directory of messages.
- Cross-outpost requests are picked up by the steward seat's genie agent, polling at a
  1-minute interval. This is the owner's explicit exception to "no polling on a timer".
  The inbox and message board are for agents on the same outpost. Design note:
  `docs/design-chat-responsiveness-no-satellite.md`.
- Comms rules (owner, 2026-11-12): instant switching between tools through a clipboard
  capsule or a link with an opaque conversation ref. Legally supported channels only.
  No client-protocol hooks. Why: switching makes up for integrations that are not
  legal.

## Profiles, cards and the directory

- The hub never hosts content, only the profile (owner, 2026-12-02):
  - visibility is private by default, or members, or public;
  - per-circle contact cards;
  - one embed URL to the person's own storage.
- A non-opted id answers the same 404 as a nonexistent one.
- Cards publish role addresses, never bindings. Direct-message replicas are an offline
  cache.
- A2A signed cards are the format for being found and reached (owner, 2026-12-14). A
  card is data only, with no executable content. Terms are required. Standing belongs to
  the seat under an owner. There is no global score. Email is first class.
- Members' directory (owner, 2026-12-15): signed cards on the hub, searched by need, not
  a browsable store. Record types: person, app, tool, offer. Listings are free. Read is
  open, act is gated. dhnt is a bulletin board. No third-party scheduler. Plan:
  `docs/plan-members-directory-2026-12.md`.
- Audience follows a public profile and signed feed. Membership is for a small inner
  circle (owner, 2026-12-07). Why: the member list is one unpaged read and rooms have a
  seat limit.

## Social

- Complement social networks, never compete (owner, 2026-12-11). One source of truth
  fans out to many targets as data packs over one generic workflow.
- Access policy: the official API first. Otherwise the bashy browser add-on in the
  person's own signed-in browser, where the person clicks the final submit.
- Direction (owner, 2026-11-23, planning): each shaped app carries its own social
  connector acting for the owner. Follow is one way. A mutual follow is a connection
  derived from the two follows, never a third record. Legacy platforms are outbound,
  best-effort mirrors.
