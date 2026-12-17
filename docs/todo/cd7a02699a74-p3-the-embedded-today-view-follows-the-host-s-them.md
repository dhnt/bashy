---
id: cd7a02699a74
kind: feature
title: P3 The embedded today view follows the host's theme; no theme switcher of its own
seq: 4763
status: todo
priority: p2
labels:
    - assistant
    - ui
created: 2026-12-17T17:14:42.368413Z
sprint: 922
sprint_id: a94c5e84-642e-5d4a-8dc5-9a95c51f4f41
sprint_title: 'Vendor assistant performance tuning: response time and tokens through the assistant door'
---

Owner 12-17: the today view embedded in Duet shows in the light theme (owner's observation; not checked by an agent). Design question from the owner: should an embedded view use the same theme as the browser, desktop or phone it is shown in, or have its own switcher and settings? Advice recorded here (the manager's, for the owner to confirm): FOLLOW THE HOST, no switcher inside an embedded view. Order: (1) the theme the assistant passes to an embedded view, when it passes one; (2) else the device setting through the CSS prefers-color-scheme query; (3) else light. Why: an embedded view is a guest in the assistant's conversation, and a light card in a dark conversation (or the reverse) is the visible defect; a second switcher inside every card is one more control per view and per device, and it would disagree with the surface around it. A person who wants something other than the host's theme asks for it by shaping, stored as data and applied on every surface, not by a control in the view (views are view-only; changes come by shaping). One UI part, every tool: the theme is a set of shared colour tokens in the kit, so today, sprint, meet and shape get it with no view code of their own. Exists in bashy: the board page already follows the device (color-scheme: light dark plus a prefers-color-scheme rule, yoke pkg/board/render.go); the meet console has a system, light or dark setting kept as data-theme on the page (yoke pkg/meet/web). So the gap is the pushed, embedded views. To find out first (prior art, small): what each assistant gives an embedded view (a theme value, style variables, or nothing), whether prefers-color-scheme inside the embed follows the assistant's own in-app theme or only the device, and the practice in the MCP view specification. Check: the today view embedded in Duet and in Dots, device in light and in dark, the assistant's own theme in light and in dark: the card matches the conversation each time. This is in Sprint 922 as the owner asked; it is a clarity item more than a speed item.

**Decision (owner, 2026-12-17): follow the host, no switcher.**

The owner's doubt: can the host's theme be found at all, or is it heuristic guessing? Answer to verify first in this story (from the manager's knowledge of the two interfaces, not checked against the live assistants here):

- It is not guessing where the assistant tells the view. The MCP view extension gives the embedded view a host context at start that includes a theme value (light or dark) and style variables, and sends an update when it changes. The OpenAI apps interface exposes a theme value to the embedded view as well. The story's first step is to print what Duet and Dots actually deliver.
- Guessing is not possible and must not be built: the view is in a frame from another origin and cannot read the colours of the conversation around it.
- Where an assistant delivers nothing, the device setting (prefers-color-scheme) is the fallback. It follows the device or browser, which can differ from the assistant's own in-app theme; that case is recorded as a known limit, not worked around.
