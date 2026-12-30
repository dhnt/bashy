---
id: 9720c1ad094b
kind: bug
title: 'bashy git: GIT_TEMPLATE_DIR is passed over, and a merge in a partial checkout writes files outside the chosen folders'
seq: 1798146267
status: todo
priority: p2
created: 2026-12-29T17:41:06.362924Z
---

Found 2026-12-29 by git's own tests and a side-by-side check, bashy 4420d2fe. (1) git init with GIT_TEMPLATE_DIR set to an empty folder still makes hooks/ and info/; git makes neither. bashy git init --template is refused clearly; the variable should be served or refused too (t6435 test 1 stops at mkdir .git/info). (2) With sparse-checkout on, git merge writes a changed file outside the chosen folders into the work tree; git leaves it out. Content, commit and status are right, nothing is lost. checkout, switch, reset, stash, add and commit -a keep to the chosen folders.
