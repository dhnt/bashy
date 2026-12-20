---
id: 8aaa9783199f
kind: feature
title: 'dhnt sentences: a person-only decision carries its risk tag, the assistant answers on the person''s words, and five role words are defined'
seq: 4917
status: done
priority: p2
created: 2026-12-19T21:19:12.899392Z
assignee: pool-ojahgz4sxiikbpxn
sprint: 944
sprint_id: ca54212c-c30f-516a-9883-5a91df329cd1
sprint_title: 'dhnt sentences: a person-only decision, answering on the person''s words, the two seat sentences and five role words'
points: 2
closed: 2026-12-20T10:10:43.451453Z
closed_by: pool-ojahgz4sxiikbpxn
submitted_by: pool-ojahgz4sxiikbpxn
submitted: 2026-12-20T10:09:37.457363Z
---

Owner, 2026-12-19, after a day of supervised sprints: should the dhnt language list be updated with the new vocabulary and sentences?

Read at the dhnt language repository's `sentences.md` (branch master, commit 1b4bd9a):
- Two of the three sentences agents failed to say today are already on the list: W3 (claim a story when you start it) and P5 (wait for the answer). The agents did not use them; that is a teaching gap, not a missing sentence.
- P1 (go or no-go) carries no risk tag. A request for a decision only the person may make, said as P1, stops at the first link of the chain and waits two hours. This happened on Sprints 938 and 943, twice in one hour. P4 shows the pattern for money only.
- Nothing on the list is the assistant answering for its person on the person's own words (`bashy approve allow ID --option yes --on-instruction "WORDS"`).
- The words sprint, story, approval, handoff and chain of command are defined. Manager, supervisor, steward, waiver and unattended are used by every brief and are not.

Candidates, to be decided by the list's own rule (additive only, every sentence runs in bashy's sentence test, a sentence stays when agents of different vendors write it right the first time from the page alone):
- P7: a decision only the person may make: `bashy approve request --kind approval --risk security --title "QUESTION" --option yes --option hold --recommend yes --ref sprint:N`; you get the request id, landed at the person.
- S4: answer for your person on their own words: `bashy approve allow ID --option yes --on-instruction "THEIR WORDS"`; you get one recorded decision the person can override.
- One line under W3 or in "Start with these ten": say W3 when you start a story, not when you submit it.
- Words: manager (the agent that conducts a sprint's delivery), supervisor (the sprint's reviewer and the manager's direct superior for that sprint), waiver (the person's recorded decision that a story is accepted on its tests with no review), unattended (a seat that runs with no approval prompts and its tool's sandbox off; the person decides it for each handoff), box and hard stop.
- Not proposed: sentences only a supervisor says (review verdict, directive, band handoff). They belong in the supervisor skill until more than one role needs them.

Work: the list in the dhnt language repository; the pinned copy and `cmd/bashy/dhnt_sentences_test.go` in bashy; one cross-vendor written test of the new sentences. It changes a public list other agents learn from, so it needs the owner's go before the first edit.

Added 2026-12-19, owner: the two sentences a person says to seat an agent, now in bashy's sprint and supervisor skills (bashy 4631aaa1): "Take sprint N." (you are its manager) and "Supervise sprint N." (you are its supervisor: review, hand off, watch, judge, report), with the optional words "with a VENDOR manager", "in DURATION" and "unattended". Candidates for the part of the list that says what a person needs to say.

Decision (the owner left it to the supervisor): its own small sprint, after Sprint 938 closes, because 938 changes how an answer reaches the agent and the new sentences should be written against what it delivers.

## Supervisor review

Draft only additive commands that pass the approval checks.

1. Compare with version 0.11. Keep every existing sentence byte-identical.
2. Run P7 with a stand-in person. Check that the risk tag routes it to the owner.
3. Verify an assistant cannot allow that request even on instruction.
4. For S4 use a separate eligible request. Require one decision with the exact words, subject to human override.
5. Require refusal outside the chain with no decision. The baseline failed this check. Omit S4 under 84c9cc33. Do not alter approval policy here.
6. Explain when to use W3, the two seat phrases and the six terms manager, supervisor, waiver, unattended, box and hard stop. Leave P5 alone.
7. Run each retained new command in the sentence test. Review the draft, matching pin and test before any shared push. Keep the public list local through the exam.
