---
id: f3847423b8da
kind: task
title: 'release fast: build + test each binary in under 5 minutes (owner goal 12-13); tag to Latest in under 30'
seq: 4366
status: wontfix
priority: p1
created: 2026-12-14T04:42:46.854409Z
sprint: 984
sprint_id: 26b3c153-cfd9-5bee-a86e-a29506091dac
sprint_title: 'Test survey: fewer, faster tests'
closed: 2026-12-28T12:02:03.74998Z
---

12-13 stopped mid-work (owner: stop all agents). WIP saved as a patch on the dev box (~/.bashy/archive/f3847423-fast-dist-wip-20261213.patch: dist CPUs/jobs sized from the host, a distjobs test; 3 files, +72/-12). Size finding: bashy ~82 MB code + 64 MB line table + 46 MB rodata + 20 MB embedded data.

## Seen while releasing rc.61 (2026-12-25)

The build itself took about 11 minutes; the checks after it took over two hours, mostly repeats caused by the scripts:

- `release-publish` needs `GITHUB_TOKEN`; without it, it stops after the local checks. Say so at the start.
- Each system in `release-qa` should run and record its result on its own, so that one failure does not repeat the others.
- A Linux target that answers from Windows ends without a message; name the system that was found.
- The Windows upgrade step needs drive-letter paths (todo b0da2164).
- Keep the compiled parts between releases, and start the sealed build at the freeze, beside the tests.
- Copy only the assets, `release-assets.json` and the receipt from the lane, over several connections.

## Owner, 2026-12-27: small changes in minutes

"We need to optimize the release build to be able to release certain features in minutes or software shaping would never work as wished for. No one will wait for a whole night for a change to take place."

Where the time goes: shaping one app already takes minutes. A release of Bashy tests every module and builds and tries every platform, whatever changed. About 87 minutes of test time in five modules on the Linux lane (2026-12-24); 156 tests of 5 s or more take 63 of them.

Order of work:
1. Apps and pages go live on their own, without a Bashy release. Write down which parts still need one, and why; move those that can be moved.
2. A small change runs only the tests it can reach (packages that depend on the changed ones, in every module) plus a fixed short safety set: install, update, start, go back. The full suites run in the background on every main commit, so a release starts from a commit that is already tested.
3. Build once: the tests link the whole program about 25 times; share one build (06f7501639b2, started). Keep compiled parts between releases.
4. Each platform check records its own result; one failure does not repeat the others.
Always the full tests before release: installer and update, sign-in and access rights, money, Git, anything that deletes or moves a person's data.

Owner, 2026-12-27, on a limit of 15 minutes: "I would not set an arbitrary time limit. I expect certain changes take longer and some in seconds." So no fixed limit for a change; the time follows what it touches.

Acceptance: a change waits only for the checks of what it can affect; what will be checked and about how long it takes is shown before it starts. Shown with real changes of each kind (a word or price, a page, a command, a part deep in Bashy), each with its measured time from yes to live, and one bad change caught or taken back.

Owner, 2026-12-27, on the expected time: "Set expectations based on otel and the longer bashy is used the more accurate the eta."
So the time shown before a change comes from recorded runs on the same computer, per check and kind of change: a range, not one number; with no records it says so and does not guess; afterwards the real time is shown beside the estimate, so that it can be seen to improve. Records are in the local span file by default (`OTEL_TRACES_EXPORTER`, telemetry.SpoolPath); they leave the computer only where somebody has set an export address.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Owner, 2026-12-28: not for now. A proposal is written, nothing was built. It can be taken up again from the saved proposal.
