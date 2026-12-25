---
id: 130c5aa9cdca
kind: feature
title: 'Hosted Today: the chat window for every owner, with a satellite or only a paired outpost'
seq: 1798146057
status: todo
priority: p1
labels:
    - today
created: 2026-12-25T20:34:39.509249Z
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Today: a steady page, live updates, and chat on the hosted page for every owner'
---

Owner, 2026-12-25: the chat window is missing on the cloud version; add it for all users, whether or not they have a satellite, including those with only registered or paired outposts.

Known: the local chat handler (yoke pkg/webconsole/today_chat.go) refuses every request that arrives through a relay, on purpose, so the window cannot work there now. That refusal is a security rule: change its contract first, then the code.

Wanted: the same chat part as the local page, not a second one. The assistant answers from the owner's satellite when there is one, otherwise from a paired outpost. When none is online the message is kept and the page says plainly what it waits for. With no computer at all the window shows the one next step to pair one. Same history on the local and the hosted page. Replies arrive over a stream, not a 1.5 s poll.

Security: only the signed-in owner reads or sends; a member, a visitor, another site's page or a plain token is refused; the exact-address rule for the page stays (a0e049215761). Prior art and pitfalls are written here before coding.

Test with fakes: satellite; outpost only; all offline, then back; no computer; a second account refused.
