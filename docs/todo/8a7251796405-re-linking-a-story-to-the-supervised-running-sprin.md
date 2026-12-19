---
id: 8a7251796405
kind: bug
title: Re-linking a story to the supervised running sprint it is already in is refused
seq: 4867
status: done
priority: p2
labels:
    - workflow
reporter: qiangli
created: 2026-12-19T00:56:34.203249Z
closed: 2026-12-19T01:08:15.458268Z
parent: 003144719ced
---

Found 2026-12-18 at the review of S930.2 (yoke c84869d2). 'bashy todo edit ID --sprint N' on a story that already belongs to sprint N is refused once N is supervised and running, because the link hook does not know the story is a member. The rule is that no story JOINS such a sprint; a member re-linked to its own sprint joins nothing. Re-linking is how a story picks up a renamed sprint's title. Contract first: A-56 gains the case; then the code.
