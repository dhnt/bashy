---
id: dcafa23dd17a
kind: bug
title: 'Viewer: the owner of the computer cannot open a book that an agent made for them'
seq: 1798146224
status: todo
priority: p1
created: 2026-12-28T14:35:01.515231Z
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
---

Seen 2026-12-28. An agent makes a book with `bashy viewer add ID -f FILE`. `bashy viewer open ID` gives an address. The person at the same computer opens it and gets 403, "Join this book first; ask the owner for an invite." The agent holds the owner key; the person has no way in. An invite from `viewer share` led to the same page in a fresh browser, by the report of another agent.

Wanted: the person who owns the computer can read every book made on it, by the address that `viewer open` prints. Other visitors still need an invite.

Check: make a book by command, open its address in a browser with no viewer cookie as the owner, and read all pages; a visitor who is not the owner is still refused.

Workaround: `bashy viewer export ID --page N --to html -o FILE`.
