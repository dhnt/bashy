---
id: 473318a20ef2
kind: feature
title: 'Chat on Today: an agent can ask with a form, ask for a secret, or show a view, in a panel above the message box'
seq: 1798146146
status: todo
priority: p2
labels:
    - today
    - app
created: 2026-12-27T10:13:04.445178Z
depends:
    - 69979bb0fe54
---

Owner request 2026-12-27: make talking with the person easy and effective,
for example one form for several questions, a prompt for a secret, or another
view, embedded in the chat. The design is left to the agent.

## Design

**Where: a panel between the conversation and the message box.** Not a popup:
a popup hides the conversation the questions are about, is easy to lose, works
badly on a phone, and takes the keyboard while the person types. One request
is open at a time; others wait ("1 of 3"). The person can fold it, answer or
decline. After that the conversation keeps one line: "You answered 4
questions", with the answers behind it. The message box stays usable.

**How an agent asks: a command, not JSON in its reply.** A model that must
return JSON inside prose gets it wrong some of the time, and a page that
guesses which text is a form is unsafe. The agent runs one command with the
form definition. The command checks it and names the fault and the fix, or
records the request and returns its id. The extra instruction is one short
sentence in the line that already comes with every owner message (yoke
`pkg/meet` `todayMailCommands`, "Answer with ..."): for two or more questions
use the form command. The assistant's own prompt gets the same sentence.

    bashy meet dm assistant ask --def FILE --json      # returns the id
    bashy meet dm assistant ask show ID --json         # state and answers
    bashy meet dm assistant ask answer ID --json ...   # owner, from a terminal

The answers go back to the asking session like a chat message, as data keyed
by field id, so the agent need not wait. States: open, answered, declined,
expired. A request whose session has ended is closed and says so.

**Three kinds, one record each:**

1. *Form.* The definition of `bashy form` unchanged: text, textarea, choice,
   multi, yes-no, required, recommended, help. No second form format.
2. *Secret.* The existing `bashy ask` request shown in the panel. The value
   goes straight to the private file of that request, never into the
   conversation, the log, the agent's context or a model. The agent gets the
   path. A form field that asks for a secret is refused and names this kind.
3. *View.* A `dhnt.view/v1` record drawn by the shared kit, as `bashy ui`
   draws it. Never markup from an agent.

## What exists (search 2026-12-27)

- `bashy form`: definition, validation, page, answers as data; refuses
  secret-named fields. Opens its own page today, not in the chat.
- `bashy ask`: private one-off value, masked, expires, returns a path.
- `bashy approve` and `bashy today answer`: approvals. They stay as they are;
  a form is never an approval.
- `docs/ref-a2ui-adaptive-cards-2026-12.md`: A2UI and Adaptive Cards were
  considered and not adopted as a format. This story keeps that decision.

## Prior art outside

MCP elicitation, specification 2025-11-25 (read at the source): form mode with
flat fields only; answers accept, decline or cancel; a client must offer
decline and let the person review before sending; form mode MUST NOT be used
for passwords or keys, which need a separate route outside the model. Taken:
flat fields, the three outcomes, the separate route for secrets. Not taken:
its schema as our format. Only ideas are taken, no code.

## Security

- The panel always names the asking agent, taken from its proven session, not
  from text it sends. An unproven caller is refused.
- All text is drawn as text. No links, markup or script from the definition.
- A form cannot approve, pay or sign in, and says so when it looks like one.
- Size and number limits per session, so an agent cannot flood the person.
- Secrets first on this computer only. A phone or the hosted page shows that a
  secret is wanted and that it must be entered on the computer.
- The answer goes only to the launch that asked, never to a later session with
  the same name.

## Slices, each usable alone

1. The form record, commands (MCP carries them), the panel on this computer
   and the phone, and the sentence for agents.
2. Secret.
3. View.
4. The hosted page (private service; ships with a release train).

Contract first: assertions in `shapeware/today-chat/CONTRACT.md` for every
rule above, a chat with no request unchanged included.

Out of scope: a new form language, nested or repeated fields, files, markup.

## Scope for v1.0.0 (owner, 2026-12-27)

All four slices, in order: form, secret, view, then the hosted page on dhnt.io. The hosted page builds on the shared Today chat that is on the hosted dev branch and not live yet; it is done when merged to dev and verified on the gate host, and goes live only with a release the owner approves. A secret is still entered only on the computer.

2026-12-28: to the backlog when Sprint 993 closed, p1 to p2. The plan stays docs/plan-today-and-long-running-agents.md.
