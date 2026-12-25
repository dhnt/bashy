# Sprint 987 plan: examples in their own repository

Outcome: bashy ships with the twelve bundled apps it needs. Every other
example and rarely used tool lives in `dhnt/examples` and still works by name.

The owner's decisions are in story 972cc34bc450 and are not reopened here.

## Seats

| Seat | Who | Work |
|---|---|---|
| Supervisor and judge | Claude | rules and cases, verdicts, report to the owner |
| Manager | Antigravity | runs the sprint; builds when the worker is busy |
| Worker | Muse | builds; all code here is public |
| Second reader | Codex | reads the fetch and update story |

This sprint starts after the local stream story of Sprint 986 is submitted, so
no more than two builders run at once. Work in own clones, rebase before each push.

## Gap, and why this is the smallest change

`dhnt/examples` holds the whole folder with its history. bashy still carries its
own copy, tests it for each release and lists it among its tools. Leaving the
copy keeps two sources. Deleting it without step 1 breaks fetch, updates and
customized starters. The first use of a tool already sets it up from source
(`internal/agentos/shipped.go`), so no new mechanism is needed there.

## Stories, in order

**1. Fetch and update across the move** (yoke). Start from the paused patch and
its four failing tests. Cases:
1. `bashy src fetch` fills `examples/` from the one commit the release pins.
2. `upgrade` from a version with its own copy keeps local changes and ignored output.
3. A customized starter whose origin is `examples/<name>` updates from the new place.
4. A starter imports from the new place, also when its objects must be fetched.
5. Offline: a cached or seeded copy works; without one the error names the fix and nothing changes.
6. Only the pinned commit is accepted; a moved branch or changed content is refused.

**2. Switch bashy over** (story 972cc34bc450). `bundled/` holds today, desk,
apps, defaults, board, toolbox, tray, self-heal, wakeup, outpost-check,
outpost-profile and source. The rest is the pinned `dhnt/examples`. Cases:
1. bashy builds and tests without the other examples, also from a plain module download.
2. Every example still runs by name on a clean machine, and appears in search.
3. An old `examples/<name>` path for a bundled app is followed to its new place.
4. Links in the documents lead somewhere, and the release steps clone what they need.
5. Go module names do not change.

**3. Move eleven tools**: karmadactl, kcat, mongosh, mosquitto, rabbitmqadmin,
valkey-cli, twilio, snow, sf, m365, gam. Cases: each still runs by name with the
same version check; each is in search but not in the main command list; the
other optional tools are untouched.

**4. Tests follow the code.** Tests of moved code run in `dhnt/examples` and
never hold a bashy release. Tests of `bundled/` stay. Record by name which
tests left, so no main-code test is lost. bashy gains no hosted CI for this.

## Not in this sprint

The test survey and the faster-tests story stay in Sprint 984. No new tool
promotion, no renamed Go modules, no rewrite of an example.

## Checks, risks and the way back

- Venue: targeted tests in the builder's clone; one clean-machine run per system before story 2 is accepted; the gate lane once at the end.
- Main risk: an installed older bashy trusts only the old module names. They stay as they are.
- The switch is one commit per repository, so reverting that commit restores the folder. History is in both repositories.
- No release and no deploy in this sprint. Hard stop: four hours of work from the handoff.
