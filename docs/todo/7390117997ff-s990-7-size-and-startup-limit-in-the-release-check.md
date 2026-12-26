---
id: 7390117997ff
kind: test
title: S990.7 Size and startup limit in the release check
seq: 1798146082
status: done
priority: p2
created: 2026-12-26T04:12:54.461606Z
assignee: claude-opus5.6
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-26T14:41:42.875603Z
closed_by: claude-opus5.6
---

Fails a release when the program grows past the limit or starts slower. Today: 264 MB, 60 to 90 ms, 137 MB memory on macOS. Set the limit after S990.1. Also find the roughly 20 ms that depends on the bashy home folder.

Plan: docs/plan-empty-shell-and-optional.md

**Finding (2026-12-26).** Same method, macOS: an empty program 12 ms, bashy 67 ms, 60 ms after the S990.1 cuts, 47 ms with an empty home folder. So about 13 ms is the home folder and 16 ms library setup. State the limit as time above an empty program on the same machine, median of 15 runs.

**Brief (2026-12-26).** Nothing in the repository limits size or start time today. Two checks, both in `tools/release`, run by `release-dist` on the files it has just built, before anything is packed or published:

1. **Size**, for every released system: the `bashy` program itself, not the archive. One table in the source with a limit in bytes per system: today's measured size with the release flags plus 2 %. Over the limit the release stops and prints system, size, limit, difference, and the two ways on: find what grew (`go tool nm -size -sort size`, or compare the package lists of the two commits), or raise the number in that table in a commit that says why.
2. **Start time**, only for the system the release machine runs: `bashy -c :` with an empty home folder, minus an empty Go program built on the spot, 15 runs each after one warm-up, the median. Over the limit it measures again, up to three rounds, and fails only if all three are over, so a busy machine does not stop a release. Limit: twice today's value on the release machine; it catches a jump, not noise.

Measured on macOS arm64 today: empty program 2.5 ms, bashy 33 ms with an empty home and 46 ms with a used one. The 13 ms from the home folder: find what is read and record it here; fix it in this story only if it is a small change, else a todo.

Tests: a file over the limit fails and one under passes; the three rounds with a fake clock; a released system without a row in the table fails. The 60 MB goal stays with S990.6.

Prior art: size limits as a table checked in the build (size-limit for JavaScript, Chromium's binary size check); the idea is taken, no code.

## Review 1 (bashy 435a912cf31d): changes requested

The size table, the unknown-target error, the build flags and the three rounds are right.

1. **Blocker.** `dist.go` runs `checkStartup` inside `Target()` while other targets still build in parallel (`Build()`,
   `d.jobs` workers). A loaded machine then gives a false release failure. Run it once in `Build()`, after `wg.Wait()`
   and only when no build failed, for the release machine's own target. The size check stays where it is.
2. **Start limit.** The release is built on the Linux release host; 62.5 ms was measured on a Mac, probably a busy one.
   An idle Mac measures about 31 ms (bashy 32.5 to 34.3 ms, `true` 1.6 ms, empty home, 7378f93d). Measure idle on the
   Linux release host, set the limit to twice that, and say so in the comment.
3. **Both errors name the fix.** Size: find what grew against the last release, or raise this target's number in
   `tools/release/limits.go` in a commit that says why. Start: run `release limits --target T --binary PATH` again on an
   idle machine, then look for new work at package init, or raise `startupLimitDelta` in a commit that says why.
4. **Test:** every entry of `release/platforms.json` has a row in `releaseSizeLimits`.
5. Not blocking: one line here on why a used home starts about 13 ms slower than an empty one, or a todo.

## Review 2 (bashy 5118d7a660a7): approved, with a text fix before the merge

The start check now runs once, after all builds. Limit 210 ms: twice the idle 105 ms on the Linux release host. Every
released system has a size row, by test. Checked by the reviewer: `go test` in `tools/release` passes; on a build with
the release flags, darwin/arm64 is 183241218 bytes and starts 32.7 ms above an empty program, both accepted; a
too-large build is refused. The full release build with this check has not run yet; the release candidate is its first.
Text fix: both errors say "in a commit that says why" instead of "only after owner review".

Builder: session agy-2931f7c0; the assignee field shows the manager who closed it. The cause of the slower start with a used home was not found; it is its own todo.
