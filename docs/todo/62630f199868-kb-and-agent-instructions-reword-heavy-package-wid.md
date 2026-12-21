---
id: 62630f199868
kind: doc
title: 'kb and agent instructions: reword ''heavy/package-wide tests never run on a dev box'' as a choice for machines with limited resources, not a bashy rule'
seq: 4968
status: done
priority: p2
labels:
    - kb
reporter: claude-opus5.5
created: 2026-12-21T12:30:05.50875Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:37:45.250751Z
closed_by: claude-opus5.5
---

Owner correction 2026-12-21 (via the supervisor): the rule 'no package-wide or heavy test runs on a dev machine' was specific to the old dev machine's limited resources; it is not a general bashy rule. Search the shipped kb (bashy kb/defaults), the umbrella kb (docs/kb) and agent instructions (CLAUDE.md files, docs/build.md, the workflow page) for statements that heavy or package-wide tests never run on a dev box. Where a page for general bashy users or contributors states it as a rule, remove it or reword it as what it is: a choice for a machine with limited resources (run heavy suites on a test host you have). Known instance: docs/kb page build-and-shape-bashy-after-installing-it. KEEP unchanged the separate safety rule about foreign conformance suites (uutils and the like run only in the contained runner, never natively). Statements ambiguous between the two are listed in the report and left unchanged. Review branch(es) + REVIEW line.
