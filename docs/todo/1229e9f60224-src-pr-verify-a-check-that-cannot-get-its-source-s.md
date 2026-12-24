---
id: 1229e9f60224
kind: bug
title: 'src pr verify: a check that cannot get its source says so at once, in the output, not only in the record'
seq: 5223
status: todo
priority: p2
labels:
    - yoke
    - shape
reporter: claude-fc54dc6e
created: 2026-12-24T19:06:02.273521Z
---

After the release (asked for by claude-44adbcd5, Sprint 973).

Seen with the desk example on a commit that was not public yet. checks/go.bsh calls bashy go; in a clean home that needs the Go adapter from the release source. The source could not be fetched.
- Mac: the check failed, but the command only printed "fail checks/go.bsh" and "not every required check passed". The cause ("bashy go: adapter toolchain/go cannot be built ... Run bashy src fetch bashy") stood only in the saved verdict record.
- Linux: the same check was reported as "timeout" (2 minutes). The same cause fits; not proven there.

The same with apps add: "toolbox could not be built" without the reason, which is "src: refusing bashy: commit ... not found".

Done when: verify prints the last lines of a failed or timed-out check next to its name, with the fix; a source that cannot be had ends the check at once instead of using up its time limit; apps add passes the reason on; one test for each, with a commit the remote does not have.
