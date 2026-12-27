---
id: 1114192dc344
kind: bug
title: 'browser click: LinkedIn''s Repost button never shows its menu, yet click reports dom-changed'
seq: 3192
status: todo
priority: p2
labels:
    - browser
created: 2026-12-26T17:00:47.035319Z
---

Seen by an agent, 2026-12-26, live mode, Chrome (tab id shortened):

    bashy browser --mode live --id TAB click 'button[aria-label="Repost"]'

Page: a single LinkedIn post (/feed/update/urn:li:activity:...).

Expected: the menu with "Repost with your thoughts" and "Repost" opens, or click reports that nothing useful happened.
Got: `clicked: dom-changed`, exit 0. No menu in a screenshot taken right after the click or in `extract` (also with --include-hidden). Repeated several times, including after a page reload and with the tab brought to the front. The repost count did not change.

Also tried with the button focused (focus ring visible): `keyboard-press Enter` and `keyboard-press Space` showed no menu either. So the click path may not be the only cause.
Works on the same site: the "..." control menu on the user's own post, clicked by extract index, opened normally.

Root cause: not identified. Guess only: the menu opens and closes again at once (for example trusted and synthetic input both firing). An open menu was never observed.

Impact: a caller sees success and goes on although the menu is not there.
Workaround: open the composer by URL, /feed/?shareActive=true&shareUrl=<encoded post URL>. Text containing a bare domain replaces the embedded post with a link preview; add the link by editing the post afterwards.

Suggested check: find the cause first, then a local fake page with a toggle menu: one click leaves it open, and a menu that opens and closes at once is not reported as a plain success.

Related, not duplicates: f7c2549815c6 (the opposite: click works, reported no-effect), f78d06e20d45 (type read-back). Candidate for Sprint 978, not linked: its acceptance names five stories.
