---
id: 7597fb1cf0a0
kind: bug
title: 'bashy node FILE.js --json is refused: bashy options are read after the script name'
seq: 5173
status: todo
priority: p0
created: 2026-12-24T07:36:39.250124Z
---

bashy node a.js --json exits 2 with '--json unsupported for node'. Real node passes everything after the script name to the script. 'bashy node -- a.js --json' works. The same loop in bashy internal/agentos/common_options.go also takes --explain and --no-input after the script name, without a word. Expected: for a front door that runs a script (node, and check npm, npx, uv and python) nothing after the first operand is a bashy option. Add a test per option against the real tool. Found while reading the Shopify CLI's help in Sprint 972.
