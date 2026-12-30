---
id: 5d06ac7c7d4a
kind: task
title: bashy without arguments shows the brief first, with a line for agents
seq: 1798146371
status: todo
created: 2026-12-30T21:08:33.572611Z
---

Owner, 30 December 2026: a command without arguments prints its default information. DECIDED (option b): bashy without arguments prints the same summary as the first page and one line telling agents how to learn more about bashy, then ends with exit 0. bashy -i opens the interactive shell. Reason of the owner: bashy is not bash, and an inadvertent call must not hang. Contract first, one assertion each: called as bash or sh nothing changes; commands piped in or read from a file, scripts, -c, -i, -l and a login shell (name with a leading dash) run as before; an agent without a terminal and with empty input gets the text; the Bash and POSIX suites stay equal. About ten lines from the last saved look, no network, no wait. Find and change our own callers that open a shell with plain bashy (terminal in the browser, Meet, tray, installer, guides, ssh) to bashy -i before the switch. Say it in the release notes: whoever set plain bashy as the program of a terminal window must add -i.
