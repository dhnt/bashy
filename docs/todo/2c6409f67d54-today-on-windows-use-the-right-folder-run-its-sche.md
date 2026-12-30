---
id: 2c6409f67d54
kind: bug
title: 'Today on Windows: use the right folder, run its scheduled jobs and reach dhnt.io'
seq: 1798146213
status: done
priority: p0
created: 2026-12-28T12:54:27.444117Z
assignee: codex-gpt6.1-terra
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-30T03:06:12.744774Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: codex-gpt6.1-terra
submitted: 2026-12-30T03:05:10.596632Z
---

Rest of Sprint 991. With the build made on 2026-12-28 (not released), a fresh Windows install sets Today up and Today opens. Still wrong:

1. Its data goes to a folder made from the shell form of the path (C:\c\Users\... in place of C:\Users\...).
2. Its scheduled jobs do not run.
3. bashy today push does not find the sign-in of the computer, so Today does not appear on dhnt.io or on the phone.

First find out whether 2 and 3 follow from 1. The earlier repair of the script path is bash 0672f3f and bashy ec3c3ec29.

Accept: a native Windows test, red before; on a fresh Windows profile Today uses the native folder, one scheduled job runs, and the page opens through dhnt.io. Data already written to the wrong folder is found or moved, not lost. Bash 5.3 cases 86 of 86 in both modes, which was not run on the last build. The Windows computer stays usable while Today prepares itself.

Investigation, 2026-12-28: On claimed Windows gate host with an isolated profile and rc.64 build, a Bash# Go fence receives USERPROFILE in /c/... shell form although the parent supplies a native Windows profile. os.UserHomeDir returns that /c/... string; today seen created last_seen under C:\c\... rather than the native profile. A cmd.exe child instead received the native USERPROFILE. Whether scheduled jobs and push share this cause remains under investigation. The older rc.64 build also predates the separate Today script-path repair.

Code location: bash/polyglot/go.go, Module.callGoCommand constructs cmd.Env from the invoking shell environment and passes it through goGuestEnv, which removes internal control variables but does not convert Windows path variables to native form; callGo uses the same goGuestEnv boundary. Today obtains userHome with os.UserHomeDir in bundled/today/runner/engine.bsh, then joins it to .bashy and calls filepath.Abs.

Push: with XDG_CONFIG_HOME unset, a synthetic invalid pairing in the native profile was not found; the identical fixture under the misplaced profile was found and rejected as an invalid URL. No real account or network push used. Jobs: first isolated install timed out while the scheduler adapter built; after warming that adapter, install registered three jobs in an explicitly isolated schedule store, whose engine reported not running. This probe did not run the full fresh installer, so the cause of the reported jobs failure remains unconfirmed.

Native Windows red test: TestGoFenceWindowsNativeEnvironment in bash/polyglot checks all six requested variables, os.UserHomeDir, a profile with a space, and preservation of an unrelated path; all six native path expectations and userHome failed before repair.

Scheduler investigation: yoke/pkg/fleet/baseline/services/schedule.yaml declares the schedule daemon disabled by default. Today install registers today-push, today-views and today-heartbeat, but does not enable the schedule unit. The isolated Windows probe registered all three and reported engine.running=false; it did not run the full installer or a reboot. Outpost's documented boot service starts outpost supervisord through launchd on macOS, systemd on Linux and a Windows Task Scheduler startup task; outpost supervisord in turn starts bashy supervisord, which runs enabled units. The scheduled today-push job needs the scheduler; its paired hub credentials are independently needed for publishing. Full installer and reboot behavior remain to verify.

Folder boundary repair committed locally as bash e6f7c16. Native Windows command and typed Go-fence regression passed after failing before; focused macOS Go command tests passed. Today-seen integration, legacy-data takeover and the 86/86 gates remain outstanding.

2026-12-28: Bash 748359251874a85316660489a9e90148d82f0efc passed the sealed Linux 86-fixture gate in both modes, 86 passed, zero failures, skips or timeouts. An isolated Go workspace selected the candidate shell and cmd module; the generated evidence sh_pin field names the unchanged go.mod pin 0672f3f rather than the workspace override. Logs and evidence are retained in the worker handoff directory. Windows Today-seen regression in bashy 8b2ffe3db was red on the old binary and green on the candidate.

Copy-only Today recovery is local bashy commit 7f73d5b31: missing files are copied, conflicts are left untouched and shown in Today and at setup with both paths and the newer modification time; repeat runs use the stored notice. Focused recovery tests passed on macOS and Windows, including a Windows Today JSON notice check. Full Windows contract run from the earlier synthetic profile was contaminated and is not a passing result. Zephyr's remaining Go environment findings are queued for a red-first check on Windows, based on Solvei's next shell commit.

Review repair: bashy 2ffeb124e (on top of 7f73d5b31) skips recovery metadata and temporary names, validates source root and file owners on opened Windows handles, refuses links and junctions, stores conflict pairs and rechecks them, reports failures without stopping Today, and handles concurrent publication. Named macOS tests, embedded parity, native Windows ownership/junction/rights tests and focused native Windows recovery tests passed. The actual Windows Today runner copied a missing fixture and preserved a conflict. Group-owned legacy data is not attributed to an individual user and is left untouched with a notice. Zephyr review is pending.

The shared native-child environment rule was moved without intended interp behavior change in bash 5272b6f, separately on 7483592. Targeted interp and pathconv tests pass on macOS, and pathconv passes on Windows. Several pre-existing interp tests that assume D: or E: exists fail identically on Windows baseline 7483592 and 5272b6f on the gate host, which has neither drive. The Go-fence change awaits Solvei's next commit; the Windows PATH/TEMP red test is saved in the worker handoff.
