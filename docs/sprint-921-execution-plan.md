# Sprint 921 execution plan: on-call elf follow-up

Sprint uuid `c8fd26b5-f343-5ad2-87cc-34947dd75219`. Follow-up to Sprint 918
(`docs/sprint-918-master-execution-plan.md`). Written at triage on
2026-12-17, before the sprint is started.

**Goal.** The on-call elf entry is submitted by the owner before
2026-12-23 11:59 PM PST, and each issue Sprint 918 left open has a passing
check on the gate host or a recorded decision. Publishing is the owner's
action.

**This sprint is also the real test of Sprints 916 and 917.** The owner
plans and steers it from a session, from Duet and from Dots, with a person
in the loop. The rows to try are N1 to N11 in
`docs/sprint-916-remote-steering-record.md`, section "Retest after Sprint
917, on Sprint 921".

## 1. Rules for this sprint

1. **A person in the session.** Automation is off
   (`bashy shape auto status`). Nothing is dispatched, reaped, closed or
   superseded unless the owner said so in the session for that item. No
   steward seat or other loop is started except by the owner, attended.
2. **Plan with the owner first.** Open with `bashy planning agenda` and
   `bashy planning guide`; the decisions in section 3 are asked there.
3. **No containers on the dev box.** OpenShell, OpenClaw and every image
   build run on the Linux gate host under a claim. Check what else is
   running there before taking it.
4. **Just enough.** Six stories; no new ones unless a check fails, and
   then one backlog story per failure.
5. **Nothing private in this repository.** The post draft and the terminal
   recording stay in the owner's local non-public folder.

## 2. Stories, in order

| Order | Story | Priority | Needs | Depends on | Done when |
|---|---|---|---|---|---|
| 1 | F4 the Duet and Dots shot (`26c7b332d6a3`) | p1 | elf host, operator's browser, the owner | decision D2 | the segment is recorded with the owner's go, or the owner decides the video shows the command line only |
| 2 | F2 acceptance evidence as worded (`f4a116f9f8e1`) | p1 | gate host | none | the new evidence target prints PASS for the audit chain and for the denials in the OpenShell log, on the gate host |
| 3 | Bug: SHELL=bashy under chat (`461349a3a597`) | p2 | gate host | none | the root cause is recorded (the helper line under `bashy -c` and under `sh -c`), then the fix has a test; or a recorded decision to leave the workaround |
| 4 | F5 fresh-clone run of the README (`22ab742fea2a`) | p2 | gate host | F2 | one run from a fresh clone with the default state directory passes, or the failing step is recorded |
| 5 | F3 the one prompt in each agent tool (`efa8383c48cc`) | p1 | gate host | decision D1 | pass or the exact failing step per tool, or closed with the owner's reason |
| 6 | F1 track the submission (`5a1a9288dfc2`) | p0 | the owner | F2, F3, F4, F5 | the owner has published and submitted the survey, or decided not to |

Why this order:

- **F4 first** because it needs the owner, who is in the session now, and
  it is the same act as the Sprint 916 and 917 retest. Its prerequisites
  from Sprint 916 are met: steering from an assistant works, and starting a
  sprint from an assistant now asks for approval where it was refused
  (fixed in Sprint 916, story `75da2d38304b`). Sprint 916 also found that
  today, sprint and meet come back in an assistant as text or a link, not
  as an embedded view; the shot shows what exists.
- **F2 before F5** because F5 runs the demo once and should run the
  version that carries the evidence step.
- **The bug is independent** of the entry: the example already works
  around it. Its first step is cheap and is the rule (root cause before any
  fix). The engine is the bash repository, not `sh`.
- **F3 waits for D1.** No tool passed the prompt in Sprint 918. The draft
  must not say a tool ran it until one has.
- **F1 is p0 but closes last.** It is the tracking story; its dependencies
  put the others ahead of it under priority-first execution.

F2, F5, F3 and the bug share the gate host, so they run one at a time.
F4 uses a different host and can overlap with F2.

Prior art for F2, the only new feature (small): inside bashy,
`bashy inspect audit verify` and the example's `check`, `check-approval`
and `check-steward` targets; outside, the OpenShell log's `policy_denied`
entries. Nothing new is taken from outside. Pitfall: the evidence step must
read the record of this run only, and must fail when the log is missing.

## 3. Decisions for the owner

| Id | Question | Options | Needed by |
|---|---|---|---|
| D1 | F3: how is the one prompt run in each agent tool? | (a) on the gate host after the certification run, with the risk accepted for one lane; (b) on a throwaway Linux host; (c) not run: close with the reason and the draft makes no such claim | 12-19 |
| D2 | F4: record the Duet and Dots segment? | (a) yes: the owner starts the elf's steward seat attended and gives the go for the recording; (b) no: the video shows the command line only | at the start |
| D3 | Residency eligibility and the patent-attorney check of the contest licence wording | the owner's own checks; confirmed or not | 12-22 |
| D4 | Publish the post and submit the OpenShell survey | publish, or decide not to | 12-23 11:59 PM PST. **Done 2026-12-18**: the owner published the post and the video and completed the survey (story `5a1a9288dfc2`) |

Raise each as a request (`bashy approve request --kind decision`) so it
shows in the one Needs-you box; do not ask by a message alone.

## 4. Dates (PST)

| Date | What |
|---|---|
| 12-17 to 12-18 | F4 with the owner; F2 on the gate host; the bug's root cause |
| 12-18 to 12-19 | F5 once, after F2; F3 if D1 allows |
| 12-20 | first reminder to the owner; the draft is current with what passed |
| 12-22 | second reminder; D3 answered; nothing new starts after this |
| 12-23 | the owner publishes and submits the survey (done early, on 12-18) |

The measured history gives about 1 hour 40 minutes of agent work at the
median and about 17 hours at the 90th percentile (`bashy sprint plan 921
--schedule`). The long item is F5, which builds OpenShell and OpenClaw
from source.

## 5. Known state at handoff

- F4 prerequisite not checked from here: on the elf host the steward
  seat's registry binding pointed at a leftover test folder (Sprint 918).
  It is repaired before the owner's attended start.
- The gate host was running another gate when this was written; the
  certification run's schedule is the owner's.
- Pre-existing red tests, not from this sprint: yoke
  `TestProfilePageVerifyRefusesCandidateFixtures` and
  `TestCensusCoversEveryPackage`; bashy `TestOutpostCheckAgentSessionJSON`.
- The sprint board in a browser (one box, planning panel) has passed its
  judge but has not been looked at by a person; that is part of the test.
