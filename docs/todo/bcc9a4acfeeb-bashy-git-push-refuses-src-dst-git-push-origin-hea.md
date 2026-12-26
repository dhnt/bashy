---
id: bcc9a4acfeeb
kind: task
title: 'bashy git push refuses SRC:DST (git push origin HEAD:main): malformed refspec'
seq: 1798146085
status: todo
created: 2026-12-26T09:26:48.862336Z
---

Agents wrote 'git push -q origin HEAD:main' and 'git push origin my-branch:main'; both answered 'push: malformed refspec, separators are wrong' and pushed nothing. Expected: as in git, push SRC to refs/heads/DST. Way round: git checkout main, git merge --ff-only my-branch, git push origin main. The error should at least name that. Seen twice on 2026-12-26.
