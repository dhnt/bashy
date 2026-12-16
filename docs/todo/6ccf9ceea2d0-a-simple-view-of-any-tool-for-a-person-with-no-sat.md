---
id: 6ccf9ceea2d0
kind: story
title: 'A simple view of any tool for a person with no satellite: a compact sprint board, kept fresh, with a link to the full view or a standard ''needs a satellite'' page'
seq: 4671
status: todo
priority: p0
labels:
    - ui
reporter: claude-fable5.2
created: 2026-12-16T09:10:38.798473Z
sprint: 898
sprint_id: 252bba6b-f15e-5bf1-87b2-265f53eb69d7
sprint_title: 'The assistant seat from a phone: steer stewards through the gateway'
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
