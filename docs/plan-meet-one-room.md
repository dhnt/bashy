# Plan: one room, and any app beside it

Owner direction, 2026-12-29. The direction is agreed; the details are a draft
for the owner to edit. Nothing starts before rc.64 and the owner's go.

## The idea

There is one thing, a **room**. A session with your own agent is the
smallest room. A meeting is the same room with more people in it.

**There is one implementation, the room** (owner, 2026-12-29). It shows only
what the people and agents in it need. With you and your assistant there is
no list of participants and no `@`; they appear when a third joins and go
away when only two are left. There is no separate chat to switch to.

A person always comes with their personal assistant; no person is in a room
without one. An agent may be in a room without its person.

| In the room | What it is |
|---|---|
| Nobody yet | an empty room: a name and a record, ready to invite |
| One agent | it works on its own; what needs a person goes up its chain |
| You and your assistant | an AI tool session, as today; list and `@` hidden |
| You, your assistant and more of your agents | your team working with you |
| You, your assistant and another person's agent | a request to that person |
| Several people, each with their assistant | a meeting |
| Only agents | they discuss for their owners |

## Rules

1. **A person speaks for themselves.** Their assistant is there too, and is
   quiet until it is asked or needed.
2. **An agent speaks for its owner**, and the room shows for whom:
   "Yara, for Ana".
3. **The chain of command decides.** An agent answers what its chain lets it
   answer. What needs the owner goes up that owner's chain and waits in
   Needs you. An approval that belongs to a person is never given by an agent.
4. **Chains never merge.** Words from another person or their agent are a
   request, never an order.
5. **Who answers.** With only you and your assistant, just write. In a larger
   room, `@name` asks one and `@all` asks everyone. Plain language works too:
   your own assistant reads what you write without an `@`, and if you say
   "everyone, what do you think?" it asks them for you. No other agent acts
   on a message that is not addressed to it, so five agents never answer at once.
6. **Joining.** Someone who joins sees what is said from then on. Earlier
   messages are shown only when the person who owns them shares them.
7. **Terminal.** Only an agent's owner sees or uses its terminal.
8. **Agents alone** need a goal and a limit on time or cost. They end with a
   short result: what was agreed, and what waits for which owner.
9. **Who may join.** People with a dhnt identity, since each needs a chain
   with a known person at its top. Guests by link come later, if at all.

## The page around it: Meet and one app beside it

Owner, 2026-12-29. Working with agents means looking things up all the time,
the sprint above all. So Meet is always there, and any app can stand beside it.

**The guideline (owner, 2026-12-29): the page works with and for agents.** It
is not a portal of boxes that a person arranges. The person and the assistant
look at the same thing and work on it together:

- **The assistant knows what is open** beside it, and what is selected. "Why
  is this one late?" needs no name or number.
- **The assistant can work the view:** open it, filter it, point at a row.
- **One action, two ways.** Whatever a button does is a command the assistant
  can run, with the same checks and the same record of who did it.
- **The assistant can draw a view** that no app has, for the question at hand,
  and the person can keep it with a star.
- **The assistant reads the record, not the picture.** Every view has the
  record it was drawn from.
- **The person decides.** An approval is shown in the view and confirmed by
  the person, never by the assistant.
- **What a view shows is information, never an order** to the assistant. In a
  room with others, what is open on one person's page is not shown to them.

- **Header.** Starred apps first, in the person's own order, then Today,
  Sprint and Team: as many as fit in one row, then "..." for all apps, the
  recent ones first (owner, 2026-12-29). These are the stars and recent apps
  that the apps page keeps.
- **Two panes.** Meet, and beside it the app chosen in the header. Choosing
  another app changes that pane only; the conversation goes on.
- **Two sizes, one page.** Every view is small in a pane and full when it has
  the page to itself. It is the same page, which follows the width it is
  given; no app gets a second version. The phone layouts are the start: a
  page in its own frame already uses them when its pane is narrow.
- **Small is also the embedded size.** The same small view is what a vendor's
  assistant (Duet, dots and others) shows inside its own conversation. There
  the assistant is already the one to talk to, so Meet is not shown, only the
  app. A small view therefore works on its own: no header of ours, no need for
  Meet beside it, and it draws the record its command returns, so that the
  data can come from the page or from the assistant's tool call.
- **The inbox: small is "answer now", full is everything.** Owner,
  2026-12-29. Every person and every agent has one inbox, with the same two
  views as any app. The small one lists only what waits for an answer from its
  owner: questions, approvals and reviews. Today's Needs you is this small
  view, not a list of its own; it is green when empty. `bashy inbox attention`
  already returns this list. An item shows who asks and for whom, what will
  happen, what it costs or risks, what is recommended, and until when; then
  the choices and room for a reason.
  - Approvals keep one record, `bashy approve`, which exists. A request goes to
    the first in the chain who may decide, and climbs.
  - Persons and agents decide on the same record. An agent decides what its
    chain allows, by command, and the record names the agent. For deploy,
    security, credentials, money, delete and access, only the person can
    decide; an agent sees the item as waiting for the person.
  - bashy draws it, never the app or the agent that asks, so the asker cannot
    dress up the question. Inside a vendor's assistant it may be shown, but a
    decision only the person can make is confirmed where that assistant
    cannot press the button (`design-one-tap-approval.md`,
    `design-remote-approval-security.md`).
- **Minimize.** Meet shrinks to a small bar that shows new messages and what
  waits for the person; the app then has the whole page. One click brings
  Meet back as it was, unsent words included. The app can be minimized too,
  and Meet is then full.
- **By asking.** "Show the sprint" to the assistant does the same as a click.
- **Small computers.** A minimized view pauses its refreshing.
- **On a phone** there is one view at a time, and Meet is the small bar.

An app that has no small layout yet still opens, and scrolls. Sprint, Team and
Today get theirs first. Two panes are enough for now (owner, 2026-12-29).

## What exists

Read from the documents and the code on 2026-12-29. Not yet tried with two
real people.

| Need | Exists | Missing |
|---|---|---|
| One record | decided 2026-12-04: the room is the conversation of record, a direct message is a room of two (`sprint-789-master-execution-plan.md`) | Today's chat and Meet are two pages with two lists |
| Names | `@NAME` is the one form; a person is one participant on every device (`plan-team-roster-and-rooms.md`) | "for whom" beside an agent's name |
| People in rooms | a person can hold a seat and post for themselves | the page offers only agents to invite; no Leave button |
| Start alone | | the page refuses a room without a participant |
| Assistant comes along | one personal assistant per owner | it is not seated with its person |
| Requests between owners | "chains of different owners never merge; they meet as requests" (`workflow-chain-of-command.md`) | listed there as in progress; check first |
| What an agent may say to others | reach is enforced; what a message carries is not (`design-circle-boundaries-for-agents.md`, `design-delegate-disclosure-policy.md`) | the main risk, see below |

## What others did before

Portals and portlets (JSR 168, 2003) had the same three sizes: normal,
minimized, maximized; WSRP showed one portal's box inside another. Taken: the
three sizes. Not taken: the rest. People had to arrange the boxes themselves
and mostly did not; the boxes did not know about each other; pages filled up
with small boxes. So the default is good without any setup, the assistant
connects what is on the page, and there is one app beside Meet, not a wall.

## The main risk

An agent that knows private things talks to other people's agents.
Instructions alone do not keep it quiet; the two design notes above say so
and name the published tests. So in the first version an agent posts to
people outside its owner's chain only when its owner is present and asked it
to, or approved that post. Agents discussing alone, across owners, waits
until the disclosure rules are enforced outside the model.

## Order of work

First sprint, after rc.64:

1. **Header.** Starred, recent, "...".
2. **One Meet page.** It serves you and your assistant with the list and `@`
   hidden: Chat, Terminal and JSON, one writing box. Everything today's chat
   can do keeps working (terminal, unsent words, phone, starting a session);
   its contract checks run against the one page, and only then is the chat
   page removed. `bashy chat` stays as the command and the engine. First a
   short comparison decides which of the two pages is the base.
3. **Meet with any app beside it.** Two panes, small and full, minimize;
   small layouts for Sprint, Team and Today.

Later, each its own sprint:

4. **A room that grows.** Start empty or with you and your assistant; invite
   people and agents; join and leave; rules 2, 5, 6 and 7.
5. **Two people.** Two owners on two computers, each with their assistant;
   rules 3 and 4 tested, the private-words case included.
6. **Agents alone.** Rule 8, after the disclosure rules.

Each step is useful without the next. Contract first in each. A look at how others do this (Matrix, Slack and Teams agents,
the A2A protocol) is recorded before step 4 starts.

Not part of this: a new chat service, messages kept on the hub, guests by
link.

## For the owner to decide

1. In a meeting, is the assistant shown in the list of people, or only as a
   small mark beside its person? Proposed: a small mark, so four people look
   like four, not eight.
2. May the assistant take notes of the meeting for its own person without
   telling the others? Proposed: the room says that it does.
