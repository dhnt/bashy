---
id: 21d01208d7ad
kind: bug
title: 'bashy video: --help shows no usage, and a link plus a question as two operands is rejected'
seq: 4613
status: todo
priority: p1
labels:
    - video
created: 2026-12-16T03:30:12.873625Z
---

Observed 2026-12-15 on the dev box.
1. bashy video --help prints an empty result envelope (outcome success, empty text) and the MCP schema, with no usage line, no operands and no example. Same for the MCP description, which is " — ".
2. bashy video URL "QUESTION" fails with exit 2: the first operand is taken as the prompt and the second is an "unexpected argument". bashy video -p "..." also fails because the door already adds -p. Only one operand holding both the link and the question works. An agent writes URL then question from what it knows of such tools; it took three tries to find the working form.

Expected: --help prints usage with operands and one example; video accepts SOURCE (a file or a link) followed by a question, and still accepts the single-operand form. A usage error names the working form as a command to run.

Verification: tests for --help text, the two-operand form and the single-operand form on a fixture provider.
