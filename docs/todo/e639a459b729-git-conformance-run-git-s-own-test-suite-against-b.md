---
id: e639a459b729
kind: feature
title: 'Git conformance: run git''s own test suite against bashy git, by test name, like the Bash 86/86 gate'
seq: 1798146013
status: done
priority: p1
labels:
    - git
    - conformance
created: 2026-12-25T01:16:39.35084Z
assignee: claude-opus5.6
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T23:23:50.457257Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T23:17:58.70088Z
---

Owner, 2026-12-24: "I think we need a campaign like bash cert for git support"; "yes, I think we should run the test - for failed ones, bashy git just fail a message for uncommon flag/options".

Why: rc.60 git deleted files real git keeps and reported success (yoke 1cde30297c94, addfc0d25f93). Our own tests did not show it.

## Rule for every test of a command bashy git serves

- PASS; or
- REFUSED: bashy git does not serve that option. It exits non-zero, changes nothing, names the option, and never points to the system's git. Allowed for uncommon options only, each on a published list with its reason; or
- NOT APPLICABLE: the test is about a command bashy git does not serve, or needs one for its setup. Listed by name.

Anything else is a defect. A wrong result with exit 0 is the worst kind, p0 when files are lost. Results are compared by test name, never by count. An option in common use is implemented, not refused.

## How

- The suite of one pinned git release, unmodified, through its own GIT_TEST_INSTALLED setting. Fetched by checksum to the test host, never vendored or shipped (GPL-2.0).
- Runs on the gate lane, never natively on a dev box.
- False passes: git's t/README says that an incomplete installed git makes the suite silently test the built git instead. The run must prove that every tested call reached bashy git and fail when one did not. The same suite is first run with real git as the control.
- No fallback to a host git during the run.

## Order

1. Baseline. 2. Commands that can delete work: reset, clean, rm, stash, checkout, switch, restore, worktree, merge, revert; these block a release. 3. Everyday: add, commit, status, diff, log, branch, tag, clone, fetch, pull, push. 4. The rest of what is served.

## Prior art

- go-git/cli has conformance/run.sh for this suite with the same setting; bashy git is built on go-git. Look there first; check its licence at the source.
- ferabido/conformance (rgit): control run with real git, strict mode without fallback, kept baseline; GPL-2.0, ideas only.
- git/git t/README: 1063 scripts on master on 2026-12-24; about 400 are named after 17 everyday commands.

Non-goals: serving every git command, passing the whole suite, a claim of full git compatibility.

## Already fixed outside this sprint, 2026-12-24

Done as ad-hoc commits after rc.60, before this sprint existed; on main, not released. Listed here so the git work is in one place.

- Data loss (yoke todos 1cde30297c94, addfc0d25f93): hard reset, stash, worktree remove, clean, rm, submodule update, a merge or pull with a folder in the way. Commits 4f30f061, 8783cf93, a7831b00, ef5bc516, 5c0e5f6b.
- Wrong result: `git add` skipped a moved submodule (c6e103185c94, b16ce3ba); commands refused or used the wrong folder below the top folder (4bcb7f69, bashy 8bb5e3f1).
- Missing forms added because the commit check needed them (1cfbc651bfd6): the `-z` listings and `show :PATH` (b16ce3ba, cdd166a4).
- Still open: c4fcc949185f, p2, not started.

## State, 2026-12-28

State of the parts: story 1 is handed in; stories 2 to 5 are partly done; four Windows stories are not started. This story closes last.
