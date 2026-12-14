# Plan: views on request — a view for every script; today stays minimal

Plan of 2026-12-14, approved by the owner the same day. It is the counterpart
for people of Sprint 866, which builds the experience for agents
([research-social-agentic-experience.md](research-social-agentic-experience.md)).
Two backlog sprints follow from it: Sprint 868
(uuid `38daaef1-733c-5785-9884-af39c685b295`) and Sprint 869
(uuid `0c354a3d-87ba-5744-95df-39514e0c73b6`). Neither starts before Sprint 866 has ended
and the owner has said go.

## Owner direction (2026-12-14)

- **The right way is to ask the assistant.** A person says "show me the sprint
  stories" or "how is the shaping going". The vendor assistant does it on
  their behalf and opens a page. `today` does not grow tiles, a catalog or
  launcher chrome; the rules in
  [design-agentic-ux-today.md](design-agentic-ux-today.md) and
  [design-agent-ui-portal.md](design-agent-ui-portal.md) stand.
- **A script needs the automatic view a tool already has.** Every bashy tool
  has a generated view (`bashy ui TOOL`, Sprint 856,
  [plan-faces-and-promotion-2026-12.md](plan-faces-and-promotion-2026-12.md)).
  A person's request is usually fulfilled by several tool calls, that is, by a
  script. The script is the counterpart of the single tool and gets the same
  generated view, in a way that is cheap in tokens.
- **today gets only the minimum**: a stats header, a link to exit and one link
  to all apps. Content is what the dhnt stack alone knows (the fleet, sprints,
  shaping), never what the assistant already provides.

## The idea in one paragraph

A tool is to `bashy ui TOOL` what a request is to `bashy ui SCRIPT`. The
assistant writes a few lines of script. bashy runs it and draws the page from
the data. The model never writes HTML and never reads the data back. A view
worth keeping is saved under a name, and from then on it costs no model tokens
at all.

## What exists

Read at source on 2026-12-14.

| Piece | State |
|---|---|
| `bashy ui TOOL [ARGS] --surface=terminal\|web\|mobile\|desktop` | exists; accepts one tool name only |
| The view document `dhnt.view/v1` (fields, table, list, text, diff, actions, section) | exists, built from one JSON value |
| Shaped override per tool (`bashy ui shape`: title, hide, order, rename, limit; one-step undo) | exists |
| `bashy ui push` to the hub page, with a size cap | exists |
| The generic MCP Apps view for any command without its own UI | exists |
| A desktop window through the tray, or a local file | exists |
| A view for a script of several commands | **absent** |
| A short answer to the model in place of the data | **absent** |
| `bashy today` with five sections, a cache and a 3-second budget | exists |
| An account, sign-out or all-apps link on the signed-in today page of the hosted site | **absent** (defect) |
| A stats line or links in today | **absent** |
| Processor, memory and disk for this machine (`bashy resource system --json`) | exists |
| The same figures for a person's other machines | **absent**; peer status reports online and version only |

## Sprint 868 — a view for any script

**A1. `bashy ui` takes a script.** `bashy ui -c 'SCRIPT'`, `bashy ui FILE`,
`bashy ui -` for standard input. The script runs in bashy under the caller's
normal gates. Its output is read as a stream of JSON values:

- one value: the view as it is now;
- several values: one section each, titled by the command that produced it
  when bashy can tell, else by the top-level key, else numbered;
- output that is not JSON: a text block, so every script has a view.

What an assistant would write for "show sprint stories and shaping":

```
bashy ui --surface=web -c 'sprint board --json --brief; shape status --all --json; resource system --json'
```

**A2. The answer to the model is a receipt, not the data.** With a surface
other than the terminal, the result is one short text: where the page is and
the section titles with their row counts. The page loads the data itself. This
is the token saving, and the acceptance measures it.

**A3. The page opens where the person is.** The existing routes only: a
desktop window or local file; the hub page through `bashy ui push` when the
machine is paired; inline through the generic MCP view, which calls the `ui`
command itself. No separate MCP tool and no new hub route.

**A4. A view is saved by name.** `bashy ui save NAME -c 'SCRIPT'` registers
the script as a command in the existing registry. `bashy ui NAME`,
`bashy ui shape NAME` and `bashy ui push NAME` then work as for any tool, and
a refresh reruns the script with no model turn.

**A5. Assistants know to use it.** One kb page in the bashy defaults and one
line in the bashy skill: to show a person something, write the script and call
`bashy ui`; never hand-write HTML. Two worked examples: sprint stories with
shaping progress; the machines with processor, memory and disk.

Generated views are read-only. An action in a view stays "copy this command".
An error names the step that failed and the command that fixes it.

**A script runs only on the person's own request, on their own machine.** The
hub is an untrusted relay (owner rule, 2026-12-08): a hub page shows the data
last pushed and never causes a run on the machine; a refresh that reruns the
script happens only in a local view (window or file) or through the inline MCP
view, and the inline view's `ui -c` call passes the same command gate and
approval as any other MCP command call.

## Sprint 869 — today: a way out

**B1. The signed-in today page has a way out** (defect, hosted plane). One
thin strip drawn by the hosted page: the signed-in account, Sign out, Switch
account, All apps. It is drawn there because the person's machine does not
know the browser session and the framed today cannot navigate the window that
holds it. It appears on both addresses that serve today. Signing out from the
page ends on the public page. Signed out, there is no strip.

**B2. A stats header and a links footer, as data** (bashy). Two additive,
optional fields in the today document, `stats` and `links`, so that every
surface shows the same:

```
3 of 4 machines online · cpu 12% · mem 61% · disk 70%
… the five sections, unchanged …
You are caught up.
All apps · dhnt.io · tessaro.sh · niwota.info
```

The stats read runs inside today's existing budget and cache. The default
links live in today's own view settings, so a person changes them with
`bashy shape wish today "…"`.

Richer sprint and shaping rows are not added to today. They are a request to
the assistant (Sprint 868).

## Stories

| | Story | Priority | Repositories | Depends on |
|---|---|---|---|---|
| A1 | `bashy ui` renders a script as one view | p1 | bashy | |
| A2 | The result to the model is a receipt | p1 | bashy | A1 |
| A3 | A script view opens as window, hub page or inline view | p1 | bashy | A1 |
| A4 | Save a script view by name | p2 | bashy | A1 |
| A5 | kb page and skill line for assistants | p2 | bashy | A1 to A4 |
| B1 | Signed-in today shows the account, Sign out, Switch account, All apps | p1 | hosted plane | Sprint 866 ended |
| B2 | Stats header and links footer in today | p2 | bashy | |

## Acceptance

Sandbox e2e with fake accounts and a fake vendor client. No deploy; a hosted
change ships with the next release train.

1. `bashy ui -c` with three commands gives one view with three titled
   sections. The JSON, terminal and web renders agree. A step that prints
   plain text shows as text. A failing step names itself and the fix.
2. With `--surface=web`, the script receipt is at most 512 UTF-8 bytes,
   including the final newline. It gives the page location and section row
   counts. An ellipsis marks omitted text. The full page keeps all rows.
3. A fake vendor client asks for sprint stories and shaping progress: one
   `ui` call, a page opens, and no HTML appears in the model's output.
4. After `ui save`, `ui NAME`, `ui shape NAME` with undo and `ui push NAME`
   work with no further script text.
5. Signed in at each address: the account is shown; Sign out ends on the
   public page with the session cleared; Switch account asks the provider
   again; All apps reaches the apps page. Signed out: no strip.
6. `today --json` carries `stats` and `links` and every surface shows the same
   lines. With the stats read made slow, today still answers within 3 seconds.
   A shape wish changes the links and can be undone.
7. The existing `bashy ui`, today, console and hosted page tests stay green.
8. A hub page for a pushed or saved view never triggers a run on the machine;
   an inline `ui -c` call from an MCP client is gated like any MCP command.

## Non-goals

Tiles, a catalog or search on today. Replacing either apps page.
HTML written by the model. A new MCP tool. A new hub route. Actions that
change data inside a generated view. An account picker. Charts. A deploy.

## Left for later

Processor, memory and disk for a person's other machines. Until it exists the
header counts the machines online and shows figures for this machine only. It
is filed as a backlog todo and is built when a saved fleet view shows it is
wanted.
