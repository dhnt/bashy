---
id: 6ccf9ceea2d0
kind: story
title: 'Sprint and tool views on Duet and dots: integrate what Sprint 856 built; the standard needs-a-satellite page'
seq: 4671
status: todo
priority: p0
labels:
    - ui
reporter: claude-fable5.2
created: 2026-12-16T09:10:38.798473Z
sprint: 910
sprint_id: 614fac95-0ab6-56c3-8c5d-0053e8a6a61e
sprint_title: 'One-tap approval for the person: on the machine now, from a phone next'
---

Owner, 2026-12-16: 'this sprint board is not working and will not work for users without a satellite. We should support a simple/embedded UI version for sprint (and all bashy tools/apps) with a link to the full version (which could require a satellite) or a message "install satellite / required" or similar standard error page.'

Inventory (inspected and tried 2026-12-16):
- The mechanism exists and is general. 'bashy ui TOOL [ARGS]' renders any tool's record as a view document (dhnt.view/v1) for terminal, web, mobile or desktop. 'bashy ui push TOOL' stores that view on the hub under the person's account, beside Today, with no satellite. Tried: 'bashy ui push sprint status' succeeded against the live hub (118,803 bytes; the view opens at /view/sprint-status for the signed-in owner).
- 'bashy ui push sprint board' fails: the record is 23.7 MB for the whole board and 493 KB for the doing column alone, against a 262,144 byte limit. The board record lists every field of every sprint.
- A pushed view is a snapshot; nothing refreshes it. Today is refreshed on request.
- An app link that needs a satellite fails without one, with no explanation.

What remains, just enough:
1. A compact sprint view that fits: per active sprint its number, title, state, stories closed of total, stories submitted and waiting, the oldest waiting, time left; counts for the rest; each row linking to that sprint's own view. An executive summary, as Today is.
2. Kept fresh the way Today is: pushed when it changes and on request, not on a timer. An interim two-minute loop runs on the dev box from 2026-12-16.
3. From the simple view, a link to the full one. Where the full view needs a satellite and the person has none, one standard page says so in plain words with the way to get one; the same page for every bashy tool and app, never a bare error. (The page is the hub's to serve; this story gives the wording and the wire contract.)
4. The same three for any tool: nothing here is special to sprints. A tool whose record is too large for a pushed view gets the fix in the error: the summary form to use.
5. In a vendor assistant that shows views, the same pushed view appears there; where it does not, the link.

Acceptance: sandbox with a stand-in hub and no satellite: the compact sprint view is pushed under the limit and opens for the owner; a change to a sprint appears without a timer; the full-view link without a satellite gives the standard page; a second tool gets the same with no code of its own.

## Triage after the owner's reminder, 2026-12-16: mostly built; this story is integration only

The owner: "we worked on it in the previous version, just need to integrate and make it right with Duet/dots." Checked: docs/plan-faces-and-promotion-2026-12.md (Sprint 856, amendment of 2026-12-13) already specifies and built this: three views kept on the hub beside Today (the sprint board, who is in a room, the active shaping stage), 'bashy ui push TOOL', "the hub page is the dependable face; the in-chat card is the bonus", every tool result ending with one link to its hub page, and a default push on the Today schedule. 'bashy ui push --default --dry-run' on the dev box lists sprint (114,523 bytes), sprint-done, meet and shape, all under the limit; so points 1, 2 and 4 of the section above are done and are withdrawn.

What remains:
1. The hub side, "a person's pushed views beside today" (story 9 of that plan), is in the hub release waiting for the owner's deploy approval (Sprint 899). Until it is live an assistant cannot list the views; the page link works.
2. After that deploy, check on Duet and dots, by an automated stand-in first: asking for sprints returns the summary and ends with the link to the hub page; the page opens with no satellite; where the assistant shows cards the view appears inline.
3. The default push of 'shape' fails when run from an agent session with no claimed identity ("unattributed agent session"); it must push as the outpost.
4. The standard "this view needs a satellite" page for a full app link opened without one.

## A room shown in Duet and dots on request (owner question, 2026-12-16)

Yes, as part of the same integration; mostly existing pieces:
- as data in the chat: the gateway's room tools (list, read, post) and room card tools (list, read, post, ack, wait) for the owner on their outpost;
- as a page: the pushed 'meet' view beside Today (it lists rooms and who is in them); a view of ONE room's conversation is not pushed today;
- embedded in the assistant: the generic view on the command tool, where the assistant shows cards; whether a card renders inline in Claude and ChatGPT is still the open proof a6bf3dddfb40.
To add here: 'show me room N' from an assistant returns the recent conversation and participants as text, ends with the link to that room's own pushed view, and shows the same view inline where the assistant supports it. The room page defect 54f4777e2c02 (missing messages, missing participants) applies to that view too.
