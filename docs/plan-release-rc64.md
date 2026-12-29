# Plan: the next release, v1.0.0-rc.64

Created 2026-12-28. The first try at rc.64 was stopped before anything was
published, so the number is free. Nothing here starts before the owner says so.

## What goes in

- Everything in main since v1.0.0-rc.63: Sprints 961, 974, 978, 988, 991 and
  993, the repairs of Sprint 995, and one test of Sprint 984.
- Sprint 980, all of it (owner, 2026-12-29).
- Sprint 996: the p0 stories that let people use Today on Mac, Linux, Windows
  and through dhnt.io.
- Sprint 998: the fleet definitions in their own repository, and a newer catalog
  without a new build (owner, 2026-12-28; `docs/plan-fleet-repository.md`,
  phase 1).
- Sprint 999: the Team page and three small repairs (owner, 2026-12-29).
- Finished repairs with an accepting review that are not merged yet.
- The release waits for the repairs of Sprint 996 and for Sprint 998 (owner,
  2026-12-28).

Not in this release: phase 2 of the fleet plan (more agent tools), Sprint 994, the study and writing stories of Sprint 995,
the backlog, and all sprints closed as won't do.

## Steps

1. Merge the reviewed repairs that wait, one at a time, with their tests.
2. Freeze the scope: one commit in each repository, `dhnt/fleet` included, all
   pins agree. Sprints 996 and 998 are accepted before this.
3. Run the full tests on Linux and Windows, the 86 Bash 5.3 cases in both modes
   and the 16 starter cases.
4. Bring the release notes up to date.
5. Build a private test version. Check it on a fresh Mac, Linux and Windows
   computer, through dhnt.io and on a phone (cda1cc605bf9 in Sprint 996). On each
   system, take a newer fleet catalog and go back.
6. Publish it as a test release and check the published files on the three
   systems.
   `dhnt/fleet` gets its first version tag together with this release, after the
   same yes of the owner.
7. Make it the current release. Then the owner tests paid work with two
   accounts (ef6c6e6236c1).

## The owner's yes

Needed before step 5 (build), step 6 (publish the test release) and step 7 (make
it current), each time anew. A change to the live dhnt.io service is a separate
release with its own yes.

## Rules

- After the freeze only a fault that blocks people goes in; then steps 3 to 5 run
  again.
- A red test is a red test: its cause is written down before anything is skipped.
- Anything not ready at the freeze waits for the next release.
