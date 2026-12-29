---
id: c623bb2d5ef7
kind: bug
title: Windows local Git transport misreads drive paths and file URLs
seq: 1798146118
status: done
priority: p2
labels:
    - windows
created: 2026-12-27T00:15:18.603459Z
assignee: codex-gpt6.1-terra
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:28:53.588408Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: codex-gpt6.1-terra
submitted: 2026-12-29T11:40:14.664525Z
---

The pure Go local transport hands file:///C:/... to Chroot as /C:/... and fails to open the repository. A raw C:/ path used as a submodule URL is misparsed as a URL with an invalid port. Reproduce both on Windows with a disposable local repository. Correct drive handling without changing HTTPS release fetches. Failing Windows interoperability tests on both 770a1dc0 and c6d58b5e include TestNativeSubmoduleForeach and TestPullMovesSubmodulePinWithUnrelatedUntrackedFile. Both use submodules created by host Git. Also affected on both revisions are TestNativeSubmoduleUpdateInitRecursive and TestVerbsKeepLocalWork.

## State, 2026-12-28

Partly done. `git ls-remote` reads a file:// address on a Windows drive (yoke 032333e1). Open: the other transport forms and the submodule case.
