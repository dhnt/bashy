# Sprint 944 master execution plan: new dhnt sentences from a day of supervised sprints

Date: 2026-12-19. Status: reviewed, in backlog, not started. The owner
gave the go to edit the public sentence list on 2026-12-19.

## Goal

An agent of any vendor, given only the sentence list, files a decision
only its person may make so that it reaches the person, and knows what
"Take sprint N" and "Supervise sprint N" ask of it.

## What happened

On Sprints 938 and 943 (2026-12-19) two supervisors of different vendors
each filed a request for a decision only the owner may make with the
go-or-no-go sentence. It carries no risk tag, so each request stopped at
the first link of the chain and would have waited two hours. Both were
filed again by hand. The same day the owner fixed two short sentences a
person says to seat an agent, and asked whether the language list should
carry the new vocabulary. Parent todo `8aaa9783`.

## The review: what inspection found

Read at the dhnt language repository's `sentences.md` (branch master,
`1b4bd9a`) and bashy's pinned copy and sentence test.

| Need | Found at source | Result |
|---|---|---|
| Claim a story when you start it | sentence W3 exists; agents did not say it at the start | one line of guidance, no new sentence |
| Wait for the answer | sentence P5 exists | nothing |
| A decision only the person may make | P1 has no risk tag; P4 shows the pattern for money only | new sentence P7 |
| The assistant answers on its person's own words | not on the list | new sentence S4 |
| What a person says to seat an agent | in bashy's sprint and supervisor skills since bashy `4631aaa1`; not on the list | two lines in the part a person says |
| Role words | sprint, story, approval, handoff and chain of command are defined; manager, supervisor, waiver, unattended, box and hard stop are used by every brief and are not | defined |
| Sentences only a supervisor says | in the supervisor skill | not proposed until a second role needs them |

Not checked: whether Sprint 938's change (an answered request continues
the requester's session) alters what P5 should promise. The manager reads
P5 against yoke `798268aa` first; if it does, that is a finding for the
owner, because an existing sentence is never changed here.

## The rule and the cases

Rule: the list is additive; every sentence on it runs in bashy's
sentence test; a sentence stays when agents of two vendors write it right
the first time from the page alone.

Cases:

- P7 as written files a request whose record shows it landed at the
  person, not at an assistant link.
- S4 as written records one decision that names the person's words, and
  the person can still override it.
- S4 is refused when the caller is not in the request's chain.
- No sentence already on the list changes by one character.
- Given only the page, an agent of each of two vendors writes P7 and S4
  right on the first try, and answers correctly what "Supervise sprint 7"
  asks of it.

## Stories, in order

| # | Story | Size | Repos | Proof | Judge |
|---|---|---|---|---|---|
| 1 | S944.1 `8aaa9783` the additions drafted in the list, the pinned copy and the sentence test | 2 | dhnt language repository (not pushed yet), bashy | the sentence test | review by the supervisor |
| 2 | S944.2 the cross-vendor written test of the new sentences; what fails is reworded once or left out; then the list is pushed | 2 | dhnt language repository, bashy | the recorded answers of two vendors' agents | accepted on the record |

Story 2 is the first to return to backlog; then story 1 lands in bashy's
test only, and the public list is not pushed.

## Spec: cost, tests, judge

- **Cost.** Four points. Expected 45 minutes of story work and 30 minutes
  of close; hard stop 2 hours 30 minutes. Basis: the ladder gives 8
  minutes a story; measured story work on Sprints 931 to 943 ran three to
  fifteen times the ladder; there is no contract check on the gate host.
- **Venue.** The dev box: one Go test and two short written exams. No
  container, no browser.
- **End gate.** `GOWORK=off go test ./cmd/bashy -run DhntSentences` in
  bashy, to be run once at the starting revision before handoff.
- **Judge.** Story 1 teaches every agent how an approval is asked and
  answered on a person's behalf, so the supervisor reviews it. Story 2 is
  accepted on its recorded answers, with the waiver recorded before
  handoff.

## Handoff notes

- Nothing is pushed to the public list before the cross-vendor test and
  the verdict on story 1.
- The exam agents get the page and nothing else: no skill, no kb search.
- No key and no real account in any run; a stand-in person answers.
- Merge locally. No deploy.
