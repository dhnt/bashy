---
id: 6a875a9c742d
kind: enhancement
title: 'Each tool says which views it has: icon, small, beside the chat, full'
seq: 1798146291
status: todo
priority: p1
labels:
    - today
created: 2026-12-30T00:24:59.458342Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

Owner, 29 Dec: every tool reports its UI support: whether it has a web view, and which sizes: minimized icon or floating, embedded (beside the chat, in Duet or Dots), full page. Apps then lists every registered app with a view, and the frame decides from the report how to lay an app out, beside the chat where it can. Exists inside bashy: bashy commands --view web (which tools have a web view), the panel record of the console, surfaces in docs/plan-shapeware-facets-surfaces-runtime.md. Today fixed in code: pageLinks marks only Sprint and Team as data-beside, and the server's frame rule allows the same two. MVP: one field in the existing record with the supported views, default full page only; the header, Apps and the frame rule read it, the fixed list goes. Pitfall: a report never widens access: the server still decides what may be framed, same origin and signed-in rules stay. Before the build: prior art (web app manifest display modes, MCP Apps display modes inline, fullscreen, pip). Takes in bf701d34 (more apps beside the chat). Not started: waits for the owner's go.

Owner, 29 Dec: a rod, not a fish. The frame offers the views; no tool has to have
a web view, and none has to fit beside the chat. A tool reports only what it has.
Nothing reported means no tile and no error; "full page only" is a full answer.

Owner, 29 Dec, the design in one line: Apps is one UI with a simple layout
manager. It asks each app which views it supports and places it on the fixed
frame: beside the chat when the app has that view and the window has room,
otherwise the full view. Apps itself is the content when no app is chosen.

Owner, 29 Dec: a tool without a web view is not listed in the Apps section at
all, not even greyed out. Order agreed: start this story after the trial branch
(Sprint 1003 and the top bar) is merged.

Owner, 29 Dec, the limit: bashy is built by and for agents. Agent chat is the
primary interface and the only required one; Apps is a convenience for people.
So the report of views is optional data on a tool, nothing depends on a page,
and the layout manager stays small.

Owner, 29 Dec, the minimum: chat, Team and Sprint are the required pages, so a
person can do the work from a web browser, also remotely. All others are optional.
