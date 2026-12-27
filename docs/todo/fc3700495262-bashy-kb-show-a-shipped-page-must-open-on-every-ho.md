---
id: fc3700495262
kind: bug
title: 'bashy kb show: a shipped page must open on every host and from inside any repo'
seq: 1798146147
status: todo
priority: p2
labels:
    - kb
created: 2026-12-27T10:25:48.951227Z
---

Found 2026-12-27 while putting the coordination rules in front of every agent.

The kb pages in bashy `kb/defaults/pages` are not in the program. They arrive
only with the default set-up step, so an updated host can miss pages: one had
none of `work-in-a-repo-other-agents-are-using` or
`working-rules-for-agents-who-decides-what`, though product text cites both.
And `bashy kb show SLUG` inside a repo with its own `docs/kb` looks only in
that ring; it neither tries the host ring nor names it in the error.

Expected: `bashy kb show SLUG` for a page this version ships works after a
plain install or update, from any folder; the repo ring wins on the same slug;
the output says which ring answered. When nothing has it, the error names the
command that fetches the default pages.

Until then, texts that every agent reads should cite built-in skills
(`bashy skill show collaborate`), not kb pages.
