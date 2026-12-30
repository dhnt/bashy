---
id: 4585b9b725b4
kind: feature
title: The remote page (dhnt.io) and Today install as an app from the phone's browser
seq: 1798146303
status: done
priority: p1
labels:
    - today
    - phone
created: 2026-12-30T04:18:43.42977Z
assignee: claude-sonnet5
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
closed: 2026-12-30T06:19:49.719461Z
closed_by: claude-sonnet5
submitted_by: claude-sonnet5
submitted: 2026-12-30T05:14:04.916819Z
---

Owner, 2026-12-29: "support DHNT/bashy be able to be added as an app on mobile devices eg iPhone and Android. Not just a link for remote access as well as local network access." and "not a real phone app. just add from browser as installed app?" Planned only; not started.

Found by reading (2026-12-29): no page has a web app manifest. Today has a Home Screen picture (180 px), the other pages have none. So Android can only make a shortcut, and the installed name, window and start page are not ours to say.

What is there, reuse it: "Add to home screen" help in Phone access (yoke pkg/webconsole/artifact/phone_access.js), pairing by code, the house and cloud marks.

Do:
1. One manifest per place (this computer, cloud): name, icons 192 and 512 px (also maskable), own window, colours, start page inside the scope. Same marks as today.
2. An "Install" button in Phone access where the browser offers it (Android), the existing steps where it does not (iPhone).
3. After install the person is still signed in or paired. iPhone: an installed page may have a store of its own, so the code from Safari may not carry over; try it on a real phone first and choose the way from what is seen.
4. A plain page when the computer cannot be reached, with "try again". No page data kept on the phone.
Security: do not keep signed-in answers in a page cache; the manifest holds no account name, token or ticket; scope only our own path.
Hosted part ships with the next coordinated hosted release.
Prior art: the web app manifest standard; Klatch is already installed this way. No new library.
Tests: manifest and icons served, scope, no secret in them, existing pairing tests; then one real iPhone and one real Android phone.
