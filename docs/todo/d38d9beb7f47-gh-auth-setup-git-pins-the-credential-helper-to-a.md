---
id: d38d9beb7f47
kind: bug
title: gh auth setup-git pins the credential helper to a versioned bashy cache path
seq: 4954
status: done
priority: p1
labels:
    - gh
created: 2026-12-21T09:57:11.642713Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:10:47.320451Z
closed_by: claude-opus5.5
---

After gh auth login through bashy's managed gh, gh auth setup-git wrote credential.https://github.com.helper = !<user cache>/bashy/bin/gh/v2.102.0/gh auth git-credential into the global git config. When bashy provisions a newer gh, that path goes away and every git operation needing GitHub credentials fails, with nothing pointing at the cause. Expected: the helper names a stable entry point (the bashy gh front door, or a version-independent link) so it survives gh upgrades. Verify: setup-git, upgrade the managed gh, git ls-remote a private repo still works.

## Root cause verified

The optional adapter invokes Yoke's NewGhCmd, which executes binmgr's versioned file without telling gh about a stable path. In CLI v2.102.0 internal/ghcmd/cmd.go, executablePath honors GH_PATH before discovering the current executable. ConfigureOurs in pkg/cmd/auth/shared/gitcredentials/helper_config.go uses that value to write the helper. An isolated setup-git --hostname github.com --force run with the cached release and a temporary GH_PATH wrote the expected quoted helper and preserved the empty helper reset. No login was needed.

Existing installations still name the versioned executable in Git config until they run `bashy gh auth setup-git` once with this version.

## Delivery evidence

The supervisor accepted Yoke 9abcfc11, including 0dd82017. Managed gh now supplies a stable hard link through GH_PATH and respects an explicit override. If refresh fails, login and setup-git stop before writing a broken helper. Other commands warn once with recovery instructions and still run.

Local vet and build passed. Setup with the cached CLI and a fixture both passed. After removing the old version, host Git ls-remote authenticated to a private loopback server via the simulated upgrade. The blocked-link test covered pr list, auth status, login and setup-git. Gate vet passed on Linux and Windows, both focused tests passed and the package passed.
