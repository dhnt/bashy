---
id: d38d9beb7f47
kind: bug
title: gh auth setup-git pins the credential helper to a versioned bashy cache path
seq: 4954
status: todo
priority: p1
labels:
    - gh
created: 2026-12-21T09:57:11.642713Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

After gh auth login through bashy's managed gh, gh auth setup-git wrote credential.https://github.com.helper = !<user cache>/bashy/bin/gh/v2.102.0/gh auth git-credential into the global git config. When bashy provisions a newer gh, that path goes away and every git operation needing GitHub credentials fails, with nothing pointing at the cause. Expected: the helper names a stable entry point (the bashy gh front door, or a version-independent link) so it survives gh upgrades. Verify: setup-git, upgrade the managed gh, git ls-remote a private repo still works.
