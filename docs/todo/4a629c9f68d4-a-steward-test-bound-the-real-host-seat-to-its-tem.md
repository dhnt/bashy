---
id: 4a629c9f68d4
kind: bug
title: A steward test bound the real host seat to its temporary folder, so steward status fails
seq: 5116
status: todo
priority: p2
created: 2026-12-23T19:24:04.077703Z
---

Seen 2026-12-23. bashy steward status refuses: the seat registry names a store in the temporary folder of TestStewardWindowStopPostsOutcome. Likely cause, not yet confirmed: the test does not isolate the seat registry under its own BASHY_HOME. Effect: the steward link in the approval chain is skipped as vacant. Expected: the test never writes the host registry; steward status offers a safe rebind when the bound store is a missing temporary folder. Check that the old store is gone before rebinding the affected host.
