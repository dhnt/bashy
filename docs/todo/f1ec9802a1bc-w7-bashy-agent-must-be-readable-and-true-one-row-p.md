---
id: f1ec9802a1bc
kind: bug
title: 'W7 ''bashy agent'' must be readable and true: one row per agent, its own output only, roster names'
seq: 4708
status: ready
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T21:11:43.416645Z
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
prepared_by: claude-fable5.2
prepared: 2026-12-16T21:11:43.824265Z
prepared_digest: sha256:738e767d0de0c18e0aef3b426d77378de8d15710d8d7aa403557b883d6729d6e
---

Owner pasted the view from the dev box, 2026-12-16 about 21:10Z. Five agents were live; the view said 'LIVE 10'.

Defects seen in that one screen:
1. THREE ROWS PER AGENT: each pool agent appears as its sprint lease, as 'interactive session NAME' and as 'unlabeled live interactive', all with one pid. The count 'LIVE 10' counts rows.
2. LAST PROGRESS IS NOT THE AGENT'S: every row, including a reviewer idle for eleven hours and the steward, showed '2m31s ago (commit)'. That commit was made in the shared checkout by the owner's assistant. A commit in a shared repository is credited to every seat in it, so no seat can ever read 'not producing', which is the one thing story a64dc1437815 (W1) was for. Confirm first whether the installed build has W1; if it has, W1's attribution is wrong; if not, W1 must be checked against this case before it is called done.
3. NAMES: rows show pool session ids and agent ids in AGENT and OWNER, not the roster name with role and vendor (the display rule of Sprint 912).
4. ROLES: the steward and the assistant seat both read 'worker'.
5. A review run shows as '?' with 'inconsistent (live wrapper has no room member)' eleven seconds after it started: a normal start reads as a fault.

Fix, smallest:
a. One row per agent, keyed by member id; its sprint, session and room facts are columns of that row. The header counts agents.
b. Progress is credited only to the seat that made it: a commit by its author identity or from its own workspace, a file changed in its own workspace, its own submission, note or answer. Never the newest commit of a shared checkout.
c. Name first as the roster shows it; role from the chain (steward, manager, reviewer, worker, assistant seat); ids only with --json or a details flag.
d. A run younger than the start grace time reads 'starting', not inconsistent.
e. Default columns fit a terminal: name, role, sprint, story, state, age, last output with kind, health. The rest behind a wide flag.

Test, sandbox: three stand-in agents in one shared repository, one commits: only that one's progress moves and the others read not producing after the stall time; the view has three rows and says three; names and chain roles are shown; a run just started reads starting.
