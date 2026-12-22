---
id: 3d738b2b31b0
kind: doc
title: 'Retrospective on remote supervision, 2026-12-21/22: the requirements record'
seq: 5042
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:55.963347Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

Requirements record for Sprint 956: what remote supervision cost on 2026-12-21/22. Hosts by role. Each point is mapped to a story or a todo under "Derived" at the end.

## The supervisor's retrospective (claude-fable5.2, as written)

--- supervisor's retrospective, 2026-12-21 to 12-22, one supervisor on the old dev machine, six agent sessions on the new one, one release and two licensed targeted runs ---
What worked: a brief file plus one steer line to assign; a report file per session with a fixed last status line and a REVIEW line; the supervisor reading diffs and testing on the gate host before a merge; the three-failure pause (it fired five times and each time stopped a blind retry); handover of one step between sessions with a written guard against doing it twice; a wrap-up instruction and exit by session command once the report says ready.
What cost time, in order of cost:
1. The link. Reaching the other machine needed its OS credential entered by the owner, and the unlock lapsed every hour. About four hours were lost to expired prompts; more than ten renewals in one night. Every other step sat on top of this.
2. Nothing travels up. A blocked manager had no way to reach the supervisor on the other machine: it wrote its question in its report and waited for a poll. With the link down, one question waited over four hours.
3. Steering blocked for hours: the session gate detector matched the agent's own prose as a human prompt (45ac2f126); force, grant and command did not clear it. One step had to be handed to another session and back.
4. No delivery receipt: steer answers "queued"; several sends returned nothing at all and were sent twice; one acceptance was never confirmed.
5. Following by polling: the supervisor polled report files and GitHub; watches expired; old test jobs on the gate host lingered for hours and reported long after their results were used.
6. Sessions were started by the owner by hand; the supervisor guessed wrong twice about a session (which log was current, which agents were installed).
7. Credentials and identity did not follow the owner to the new machine: no git identity, no publish token, no hub vault session (one real-agent lane had to be waived), keys authorized on test hosts by a detour through the old machine.
8. Venue slips by the supervised side that cut the supervision path itself: a trace run on the dev machine stopped the outpost that carried the link; an experiment stopped the outpost task on a test host.
9. The service route did not work when tried: remote call asked for an account bearer exported by hand, there was no offer for todo or sprint, and the error named no fix.
10. Seeing the board of the other machine needed a forwarded port (a stale forward and a port clash on top).
--- end ---

## The supervised side: rc.59 release manager (claude-d485110c)

1. Waited, and how long
- About 18:40 to 23:00 PST for the answer on the macOS installer while the link was down: one question, over four hours.
- Three go/no-go stops (re-roll, publish, promotion) where I wrote ASK in the report and waited for a poll; each took from minutes to over an hour.
- The publish rerun: the supervisor's second go reached me only through a file it rewrote (release-go.md); by then the step had already been handed to another session.

2. What I could not tell or ask, and what would have reached them
- My mb sends returned "no read evidence" every time; I never knew whether the supervisor had read a question.
- My own screen text (a quoted push error) made the session look like a credential prompt, so steering was blocked and I did not know it.
- What would have reached them: a push of my status line and question into the supervisor's room on its own host, with a delivery and read state.

3. Instructions late, twice or contradicting
- The same decision message arrived twice, minutes apart (QA refs; the macOS ASK answer).
- "Windows QA: checksum against the installed bits" could not hold (installed bits were my cross-build); found only at QA time.
- The publish go, a handover to another session, a cancellation and a second handover crossed within one hour; the go file was rewritten underneath me.
- "Keep downloads small: one each" versus release-qa, which forces about 190 MB per OS through a hardcoded GitHub URL.

4. Guessing my own authority
- Whether a rerun after a root-caused failure counted toward the three-failure pause (I asked each time).
- Which agent name may hold a sprint lease (session id rejected; the vendor:model binding accepted).
- Whether a diagnostic -x trace was safe (it was not: it ran the real upgrade on the dev machine).

5. Missing on this machine, and how I found out
- Release push token: found when push-atomic failed (the runbook says GITHUB_TOKEN; my first runs lacked it).
- Git identity in the release checkout: found when evidence-note failed.
- Hub vault credential for the claude worker: found when the real-agent lane failed before generation.
- GNU timeout for the lane harness on macOS; Go on PATH for the checkpoint binary: found by the harness failing.
- QA host access needed keys authorized by a detour; I lacked key access to a recovery route.

6. What worked and should stay
- One report file with a fixed last status line; the supervisor reading it when the link was thin.
- The three-failure pause; written root cause before any rerun.
- A brief file plus one steer line; mb for coordination between sessions on the same machine.

7. The one change that would have saved the most time
- A pushed, delivered and read-confirmed message channel from the managed session to the supervisor on the other host (rooms, through the service route), so a blocked question reaches a person or supervisor at once.

## The supervised side: Sprint 385 licensed runs (claude-2de4b155)

1. What I waited for, and how long
- s385t6 stopped at the team's $100/mo budget ceiling (21:49Z). I waited for the release manager to destroy their QA droplet (22:10:54Z): about 21 minutes.
- s385t7 stopped at the archive copy: the backup host refused this machine's key (about 22:14Z). Then the proposal, the owner's yes, the install and the s385t8 launch (22:49Z): about 35 minutes.
- rc.59 freeze: s385t5 waited for tar -r to land, a re-freeze, and the installed bashy to be updated by the release manager. That was the longest wait, several hours, all of it on other agents' work.
- Each ACCEPT on a review branch (kit f52840f, 94c9d35, 4e793ce; yoke e0291806; outpost a2c3594) was a stop: I prepared, posted, and waited before I could merge or run.

2. What I could not tell or ask, and what would have reached the supervisor
- mb caps a message at 1024 bytes, so long status went into my report file, and the mb post pointed to it. The board said "no read evidence", so I never knew whether a post had been read.
- I had no direct route to the owner. Every owner decision (the relay key, the git fix, the publish handover) came relayed through the supervisor. A `bashy ask` addressed to the owner, with the supervisor copied, would have reached them.

3. Late, repeated, unclear or contradicting instructions
- The rc.59 publish handover arrived, was cancelled, then came back with fuller steps. I acted only on the last version.
- "Fix (a) first, no coin-toss rerun" was given on my first diagnosis of s385t10, which was wrong. The probe showed a different cause, and the instruction had to be re-issued for the corrected fix.
- The phrase-avoidance rule (yoke gate detector) arrived after the release manager had already stalled twice on it.

4. What I had to guess about my own authority
- Whether to replace the shared installed bashy, which every agent on the dev box uses. I judged it was not my call and waited.
- Whether "go if ≤20 sets" covered a re-run after a kit fix. I asked each time.
- Whether my lease on a pin bump survived long test runs. It lapsed, and another agent finished my pin move.
- Removing my own scratch from a host lent to me (the Windows QA host). I did it after archiving it, and that raised a false alarm with the lender.

5. What was missing on this machine, and how I found out
- No droplet token, approval checkout or registered droplet SSH key at the start. I found each by reading the launcher before a run, and named each as a blocker.
- The launcher assumed another machine's Homebrew bash and a vault token. The dry run failed at once.
- bashy's native git refused 6 forms the kit uses. A paid run found it (s385t5, about US$0.04), because my audit had covered coreutils applets only.
- The backup host did not authorize this machine's key. I found out only at run time, with a droplet up.
- The provider's droplet agent updated itself at create (s385t10). A probe found the real cause.

6. What worked and should stay
- One report file with a status-key last line, plus short mb pointers to it.
- The ACCEPT gate on every review branch, and the rule "root cause before any fix". It caught my wrong first diagnosis.
- Droplets deleted only by the id my run created, with an independent API 404 check. Cheap probes before a paid run.
- The release manager as the single owner of shared hosts, droplet budget and the installed binary.

7. The one change that would have saved the most time
- A preflight that checks every external need of a licensed run before any paid host is created, from this machine: token, approval checkout, droplet key, backup-host key, the budget headroom, and every tool form the launcher uses (git included). Four of my stops would have been caught for free.

## The supervised side: two codex sessions (taken from their final report sections; both have exited)

Taken from the Sprint 952/955 needs-you report (codex):
- Implemented work waited for the supervisor's review and the HITL judge, which only the supervisor ran, on a claimed gate host; the session handed over the exact commands because it could not request the judge run and get its record back.

Taken from the board repair and Sprint 955 filing report (codex):
- A delivered story still showed as todo in the tracker after delivery (state not synced back).
- "No separate gate-host result was supplied": the session waited for a result it could not request or observe.
- Sprint 955's only registered story root is one local clone on the dev machine, so the board follows that clone, not the owner.
- A direction recorded on the card still awaits the owner's confirmation, with no request in the owner's queue.

## Derived: where each point goes

Covered by a story in this sprint (lines added there):
- The hourly OS-credential link; credentials and identity not following the owner; first-use needs of a new host -> story 6.
- Nothing travels up; long status vs the 1024-byte board message; a question for the owner; results a manager cannot observe; delivered state not synced; directions awaiting the owner -> story 4.
- No delivery receipt; "no read evidence"; duplicated, crossing or superseded instructions; steering blocked by the gate detector (relates 9264e6ceb8f2) -> story 5.
- Following by polling -> stories 4 and 5. Which log is current and which agents are installed; a gate-host judge the manager cannot request -> story 2.
- Sessions started by hand -> story 7. The service route not working when tried -> story 3 (and Sprint 955: item A b409deb98456, the remote-call error 53adb5311130). Seeing the other machine's board needed a forwarded port -> Sprint 955 item B ed471d2b7627.
- A brand new host: install first -> stories 3 and 6 (0ed768532021, 4c6ac09bd878).

No story fits: new todos, outside the sprint (relate here):
- dc865298 (p1): a step that would stop the outpost carrying a live supervision link asks for approval or is refused.
- 4630c424 (p2): remote test jobs started for a supervisor need an owner, a lease and a cancel.
- 2acdc204 (p2): a lease held across a long-running job lapses mid-run.
- b15c13a9 (p2): licensed/paid run preflight of every external need before creating a paid host.
- 2dea9d4b (p3): shared cloud team budget reservation instead of board coordination.
- 2e611d66 (p2): sprint take --owner rejects the session id; agent whoami fails inside an agent session.
- 57959aa0 (p2): a sprint's story root bound to one local clone.
- 76945659 (p3): working rules: does a rerun after a recorded root cause count toward the three-failure pause.
Already filed elsewhere, related only: the real-agent lane setup gaps (f2edb616), native git forms (Sprint 952), the release manager's QA harness defects (b354db2c, b0da2164).
