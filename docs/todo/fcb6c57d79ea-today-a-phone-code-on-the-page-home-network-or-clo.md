---
id: fcb6c57d79ea
kind: enhancement
title: 'Today: a phone code on the page, home network or cloud depending on which page it is'
seq: 1798146076
status: done
priority: p1
created: 2026-12-26T03:43:05.460462Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:02:49.900254Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T05:30:16.704355Z
---

Owner, 2026-12-25: "add a qr link for phone access on the lan for the today page or the cloud depending which page it is?"

CORRECTED 2026-12-25 after the owner pointed out that the local console already has this. Reuse, do not rebuild.

Already there: Settings, "Phone access", in the local console (pkg/webconsole/artifact/app.js from buildPairing to pairInstructions;
pair_settings.go; the same tickets as `bashy app pair`): both codes (name and address), one use, about two minutes, choice of apps and
duration, renew, revoke, "Add to home screen" help. The outpost program itself has no code of its own; its page is reached through
this console.

What is missing, and all this story does:
A. The Today header gets a small phone icon, "Open on your phone".
   - Page on this computer: it opens that same Phone access panel. Move the panel into one shared part used by Settings and Today;
     no second copy. From Today the pass includes Today and the phone lands on Today.
   - Hosted page: one code with the plain address of the hosted Today page, no ticket, session, token or account name. The phone
     signs in as usual. The address is shown under the code.
B. Today as an app a phone may be given: read the feed and chat with running agents. Not from the phone: start an agent, choose the
   assistant, "without asking me first", minting codes. Refused by the server and not shown. The existing default set and the
   existing opt-in for terminal and files stay as they are.
C. When phone access is off, the panel today shows a command to restart with. A person must not have to type it: an "Allow phones on
   my home network" button for the signed-in owner does what that command does, survives a restart, and can be turned off again. No
   firewall or router change. If it cannot be done, say why in plain words.

Tests: the shared panel in both places, Today in the pass and the landing page, each refused action, a revoked phone with an open
stream, the hosted code holding only the address, C on and off and after a restart, owner only. Existing pairing tests stay green.
Contract first, red first. C opens a port: contract text to the supervisor before code.
The trial server stays on this computer only until the owner says yes to opening it on the home network.

Owner's yes, 2026-12-25 ("sure go ahead what ever it takes for you to complete my requests"): the test version may be opened to the
home network for the phone test, after the supervisor's security read, and is closed again after the test. The installed bashy, a
release and the hosted service are not part of this yes.
