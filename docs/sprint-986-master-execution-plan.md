# Sprint 986 plan: steer your agents from Today

Outcome: the owner steers supervisors and sprint managers from the Today chat and
reads their answers there. The page stays still while it updates, and the same
chat is on the hosted page, with or without a satellite.

The first point was the goal of Sprints 975 and 976 and was not met, so it comes first.

## Seats

| Seat | Who | Work |
|---|---|---|
| Supervisor and judge | Claude | writes the rules and cases, judges, reports to the owner; writes no story code |
| Manager | Codex | runs the sprint and builds the steering story, then the hosted chat |
| Worker | Muse | builds the local stream story (public code only) |
| Second reader | Antigravity | reads the steering and stream changes before they go to the judge |

At most two builders at once. The private hosted code goes to Codex only.
Each builder works in its own clone, never in the shared checkout. Hard stop:
six hours from the handoff; an unfinished story then returns to the backlog.

## Story 1: steer from the chat (2f7fa1c5c868)

Causes (product gap): the chat runs a one-off agent that is not told its role,
the page has no way to choose a supervisor or manager, no answer comes back,
and a live session's seat can show as lapsed.

Rule: the owner can address the assistant, a sprint's supervisor or a sprint's
manager. The words reach that session unchanged, marked as from the owner. The
answer comes back to the same chat. The page never claims a delivery that did not happen.

Shape: a "To" choice in the present chat, filled from the team record. Delivery
uses the steering and message commands bashy has; no language model stands
between the owner and a chosen seat. The assistant gets a short role text: who
it is, how to read the board, and how to pass an instruction on.

Cases:

1. The "To" list shows the assistant and each open sprint's supervisor and manager, by name and sprint, with what each does now.
2. A message to a manager with a live session reaches that session once, unchanged, marked as the owner's.
3. The same for a supervisor, also when the supervisor is a session the owner opened by hand.
4. The answer to that message appears in the chat under the right name, without a reload.
5. Each message shows its state: sent, delivered, answered, or not delivered with the reason and the next step.
6. A busy session gets the message at its next stop; the chat says it is waiting.
7. A stopped or limited session, or an empty seat: the message is kept in that seat's inbox, and the page says so. The next holder of the seat sees it.
8. A live session's seat is not shown as lapsed.
9. "Tell the manager of sprint N to do X", written to the assistant, is passed on word for word and reported back. "How is sprint N going?" is answered from the board.
10. An empty assistant seat is filled in one choice on the page, and stays filled after a restart.
11. Only the owner's sign-in may steer. A paired phone needs the write grant, and the shaped feed can never send. The target comes only from the server's list, never from an address.
12. An agent cannot send as the owner by this path, and a chat message never answers an approval.
13. A command does the same with `--json`: list the seats, send, read the answers.
14. Direct messages, the Steward window, `bashy chat steer` and `bashy sprint instruct` work as before.

15. The reviewer named at a sprint's handoff is its supervisor: it may steer that sprint's manager, and nobody else gains anything.
16. The owner starts a new agent session from Today: choose a member, say what it is for. It runs without a terminal window, outlives the page, and is in the "To" list at once. Whether it may work unattended is the owner's own choice there, and off unless chosen.
17. A supervisor hands its supervision to that session: every sprint it supervises, with one brief of what is open, decided and waiting. The new session confirms it has read it, the old one loses the seat, and the managers' questions and submissions go to the new one. Running work does not stop.
18. If the new session does not confirm, the old supervisor keeps the seat and the owner is told.
19. From the chat the owner tells the new supervisor to start another sprint. It creates the card and plan and hands it to a manager, and both show in the "To" list.

Contracts first: `today-chat` and `chain-of-command`. The automated test uses
stand-in agents in real sessions and runs cases 2 to 5 and 16 to 19 end to end.

**The owner's closing test (owner, 2026-12-25).** The owner starts a session on
Today. The present supervisor hands its supervision to it. The owner goes on
from there, in the chat only, and starts a new wave of sprints. The sprint
closes after this has worked, not before.

Not to build: a terminal in the page, group chat, a new message store.

## Story 2: the local page (cfe3f9e2ec78)

Root cause (product defect): the page polls every 15 seconds and sets the
whole left frame again whenever its digest of the record changes. The digest
includes `stats`, the "N agents live" line, which changes all the time.

Start from yoke branch `s986-today-stream`: its tests fail on purpose.

Rule: counts are not content. The page receives changes over server-sent
events, the way the board does. The left frame is never seen blank or jumping.

Cases:

1. Ten changes of `stats` and one changed row: the status line updates by itself, the row changes, scroll stays, and no blank reload is seen.
2. Any number of open pages share one read of the record. No page open: no reads.
3. A read costs about 2 seconds, so one runs at most every 15 seconds. A changed row shows as soon as the read has it, within about 20 seconds.
4. A failed read keeps the last good content.
5. New content is prepared out of sight in a second frame with the same sandbox, and shown when ready. If it is not ready in 5 seconds the old one stays.
6. While the person has focus in the frame, nothing is swapped; the page offers "New items, show".
7. A hidden tab closes its stream and opens it again when seen. A dropped stream reconnects; polling is only the fallback.
8. The stream ends after about 10 minutes and reconnects, so access is checked again. It passes the same gate as the polled read.
9. The "needs you" list is redrawn only when it changed.
10. Every assertion of `shapeware/today-chat` still passes: the frame stays isolated and has no network.

Not to build: a socket, changing single rows inside a shaped page, a new endpoint for the feed.

The existing test `TestTodayRefreshStableTimes` expects one direct reload after a new item. It changes with this story; record why in the commit.

## Story 3: the hosted chat (130c5aa9cdca)

Shape: the hosted page asks the person's own computer to run the chat
commands bashy already has (`bashy meet dm assistant send` and `read`), over
the route it already uses for Today. It reaches a computer through a satellite
or as a paired outpost. The local console keeps refusing relayed requests, so
no new way into it is opened. The page shows the same chat part as the local
page, not a second one.

Change `shapeware/today-chat/CONTRACT.md` first. Cases, one assertion each:

1. Owner with a satellite: send, and the answer appears.
2. Owner with only a paired outpost and no satellite: the same.
3. The same history on the local and the hosted page; it lives on the person's computer.
4. Every computer offline: the page names what it waits for and keeps the unsent text in that browser; it sends once when a computer is back. Nothing is stored on the hosted side.
5. No computer at all: the window shows the one next step, pairing one.
6. No assistant chosen: the page says so and names the step.
7. A member, a visitor, a second account, a bare API token, another site's page and a request without an origin are refused before any chat text is read.
8. The computer checks that the caller is its own owner, and accepts only the fixed chat operations: list the seats, send, read. The message is data: text that looks like an option or a command is neither.
9. Chat text is in no hosted table, task record, log or audit line, also after a failure or a late answer. Audit keeps who, when and the outcome.
10. A retry with the same message id starts one run. Message size and rate are bounded.
11. The answer is drawn as text or safe markdown, never as HTML.
12. A chat message never answers an approval.
13. Steering a supervisor or manager works from the hosted page by the rules of story 1. An older bashy or outpost: the window says to update that computer, and Today itself still works.
14. The local page, paired phones and all present assertions keep working; a relayed request to the local console is still refused.

If the paired computer's outpost needs a change, it is in scope only as far as
case 8 needs it. Say so on the thread before building it. Prior art and known
pitfalls are recorded on the story before coding. Not to build: a second chat
store, a hosted assistant.

## Story 4: acceptance (e0e741dd1863)

One end-to-end run on a claimed gate lane for the sprint's acceptance points,
then the `today-chat` and `agent-identity` judges against the candidate pins.
All with stand-ins: no real account, no person needed.

## Delivery

- Red test first, cause recorded, targeted tests on each change; the affected package suites once before submission, no full suite per merge.
- Submit each story when it is finished. The judge rules on the branch before anything goes to a shared default branch.
- No deploy and no release: the local part ships with the next bashy release and the hosted part with the next train, each on the owner's go.
