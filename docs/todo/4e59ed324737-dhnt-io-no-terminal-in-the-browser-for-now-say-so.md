---
id: 4e59ed324737
kind: enhancement
title: 'dhnt.io: no terminal in the browser for now; say so, and offer the home network instead'
seq: 1798146341
status: todo
priority: p1
labels:
    - today
    - terminal
created: 2026-12-30T18:32:40.262905Z
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
---

Owner, 2026-12-30: a terminal causes a lot of traffic (his belief, not measured); switch it off on the dhnt.io version for now, just show that it is not supported there, or if possible send the person to the home network when on the same one.
Found: the chat on dhnt.io already hides its terminal without a word. A browser terminal through the connection to a computer still exists on the relay servers.
Done means: 1. where the terminal would be, the hosted chat and the apps page say: 'The terminal is not supported on dhnt.io. Open it on your computer or on your home network.' 2. The browser terminal is refused at the server too, on the main site and on the relay servers, with the same sentence, not only hidden; the console's own terminal page opened through the relay is included. It is off by default with one owner setting to turn it on again. 3. bashy ssh, remote commands, the assistant's work, chat and the desktop view keep working exactly as now: tests for each. 4. On the home network: a page on dhnt.io cannot find out by itself whether the computer is on the same network, so no automatic redirect. Show a plain link 'Open on your home network' with the address the computer reports live, only to its signed-in owner, not stored, and only when Phone access is on; if it does not open, the person is told why. 5. Measure the relayed bytes of one terminal hour and one chat hour on a stand-in once, so the owner can decide later with numbers.
