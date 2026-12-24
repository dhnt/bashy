---
id: a1aa8ff27f30
kind: requirement
title: 'Replace bashy/examples with the repo dhnt/examples as a submodule at the same path'
seq: 5230
status: todo
priority: p2
labels:
    - examples
reporter: claude-44adbcd5
created: 2026-12-24T19:44:04.642958Z
---

Owner idea, 2026-12-24: move examples out of bashy into a repo dhnt/examples, mounted as a submodule here. Owner is unsure about timing and idea; not decided. Facts at bashy b2348b7f: 101 folders, 1581 files, 31.6 of 73.3 MB, 77 go.mod files; about 75 folders are embedded in the bashy binary (internal/agentos/adapterembed), 43 Go files outside examples name them. Advice: not in rc.60; first sort the folders into shipped apps (today, tray, apps, desk ...), which stay with bashy under a clearer name, and pure examples, which move. A mass change: needs its own sprint and written plan before any move (CLAUDE.md).

Owner decision, 2026-12-24: replace the whole folder with a dhnt/examples submodule at the same path, a pointer only, no split. Timing: after rc.60. To settle in the written plan: keep the history of the files; clone, build lanes, release build, `bashy src fetch` and the managed checkout must fetch the submodule; the embedded copies (adapterembed) and digest tests compare against the pinned version; Go module paths and pins of the 77 example modules; a change to a shipped app such as Today takes two commits, examples first; one full test run on Linux, Mac and Windows; rollback is one revert.

Agreed with the owner, 2026-12-24: the layout stays the same; bashy pins one exact dhnt/examples commit. Goal: shorter test time, measured before and after. Results are reused while neither the pin nor the bashy parts an example uses changed; a moved pin tests only the changed examples; a small selected set (desk, apps) runs for bashy changes, the full set before each release.
