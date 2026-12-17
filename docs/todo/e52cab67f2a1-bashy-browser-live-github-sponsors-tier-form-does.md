---
id: e52cab67f2a1
kind: bug
title: 'bashy browser live: GitHub Sponsors tier form does not save after type + click'
seq: 4764
status: todo
priority: p2
labels:
    - browser
created: 2026-12-17T17:50:51.719565Z
---

2026-12-17, github.com/sponsors/ORG/dashboard/tiers/new: 'type #amount 50' and 'type #description TEXT' report typed and extract shows the values, 'click button[value=save_draft]' reports clicked: dom-changed, keyboard-press Enter reports pressed (trusted), yet the page stays on the form with no error and the tier list shows 0 draft tiers. The profile form on the same site (input[type=submit] 'Update profile') saved fine. Suspect: typed values not registered by the page's own input handling (number input / markdown editor component), so its submit handler sees an empty form. eval is blocked by the site CSP. Expected: the draft saves, or the click reports no-effect with a reason.

2026-12-17 follow-up: the form saves when each 'type' is followed by 'dispatch-event input --on SELECTOR' and 'dispatch-event change --on SELECTOR'. So the gap is that 'type' does not fire the input/change events this page listens for; it should fire them itself.
