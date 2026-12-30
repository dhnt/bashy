---
id: 11fed8bddd53
kind: feature
title: 'Challenge guide: a reusable skill that takes a person from a challenge''s rules to a submitted entry'
seq: 1798146347
status: submitted
priority: p1
labels:
    - examples
created: 2026-12-30T18:56:33.16562Z
assignee: agy-gemini4-carbon
sprint: 1009
sprint_id: dee2e364-9ea2-513f-9db7-07b061499c33
sprint_title: 'Coding challenges: find them, and a guided way to enter; first run on the DEV New Year Challenge'
submitted_by: agy-gemini4-carbon
submitted: 2026-12-30T19:48:25.337717Z
---

Owner, 2026-12-30, verbatim: "a bashy skill-script/app guide your through to build for such challenges - dogfooding, we already joined one, build the workflow for submitting for this new one and will reuse for future challenges"

Base it on what was really done for the OpenClaw Challenge Round 2 (Sprints 918 and 921, example on-call-elf, submitted 2026-12-18). Read those stories first, especially 5a1a9288dfc2.
Steps: 1) read the challenge page, its contest rules AND the official rules they refer to; save a dated copy and a checklist. 2) go or no-go: eligibility, solo or team, start date, licence granted to the host, cost, time left. 3) pick the prompt and one idea; the person decides. 4) build in a new public repository. 5) fresh-clone run of the README. 6) demo: link, video or screenshots. 7) draft the post from the host's template, with required tags, credits and an AI-assisted disclosure. 8) check every requirement, PASS or FAIL. 9) the person publishes. 10) record the link, note the result date, write down what to improve.

Rules: challenge facts live in a data file per challenge, not in the script, so the next challenge needs no code change. The person publishes, signs up, accepts terms and answers surveys; the agent never does. A secret and private-data check runs before the repository or post is public. Reminders 3 days and 1 day before the deadline.
Done: used for the DEV New Year entry; replayed with stand-in data on a differently shaped challenge; tests without network; reviewed by another vendor.

## Stages, consolidated 2026-12-30

Owner, 2026-12-30, verbatim: "we should have done this before but still we have some materials for learning? the presidentail chanllege we prepared for as welll the previousd dev.io chanllenge. so the workflow could be finalized/stages/steps needed"

Sources: OpenClaw Challenge entry (5a1a9288dfc2, 856bce48d8f3, 9947473939db; submitted 2026-12-18) and the Presidential Superintelligence Competition preparation (docs/media-desk-reference.md section 4 playbook; Sprint 589 PDF and video stories). No record of a submitted Presidential entry was found, so it teaches preparation, not submission.

1. Find: challenge, source link, deadline with time zone.
2. Rules: dated copy of every rules page; checklist; go or no-go. PERSON decides.
3. Idea: up to three ideas scored against the judging criteria. PERSON chooses.
4. Build: new repository, inside the entry period; credits kept from day one.
5. Prove: README run from a fresh clone; every claim has a run behind it.
6. Show: screenshots, narrated video or PDF as the rules ask. Script and rough draft first, PERSON approves, then the final render (OpenClaw lesson: four drafts before final). Reuse examples/record, video, desk viewer, transcribe.
7. Write: post from the host's template; tags, credits, AI disclosure; PERSON edits.
8. Check: every requirement PASS or FAIL; secret and private-data check; reminders 3 days and 1 day before.
9. Submit: PERSON publishes and accepts terms; also side forms (OpenClaw needed a separate survey).
10. After: record link and result date; answer comments; share; write lessons into the challenge data file.

The data file must say which outputs are needed (post, repo, video, PDF), solo or team, and age limits, because the two earlier challenges differ in these. These stages extend the numbered steps above; where they differ, these apply.

## Stages confirmed by the owner, 2026-12-30

Owner, verbatim: "yes. ules, idea, plan, build, demo, writing, check, submit, look back === validate before submission - a skill-script for validation/ and reminders for due date etc. and maybe a simple web ui tracker etc."

The nine stages, in this order, replace the ten above as the names used everywhere: 1 Rules, 2 Idea, 3 Plan, 4 Build, 5 Demo, 6 Writing, 7 Check, 8 Submit, 9 Look back. Finding a challenge comes before them (74a880ac4f9b). The details above still apply: Prove belongs to Build, Show is Demo, After is Look back. Check is a gate: no Submit before the validator passes. Validator, reminders and tracker are now separate stories on this sprint.

## Presidential Challenge as the fuller model: apps per stage, and a team mode (2026-12-30)

Owner, 2026-12-30, verbatim: "presendentail challege is a more comprensive one. the apps/tools used. brainstorm/ vote for a team"

Read as (assistant's reading, not yet confirmed by the owner): the guide names the app for each stage, and supports a team that collects ideas and votes. The nine stages stay as they are.

What was really used there: the brainstorm app, to write ideas, vote and make a shortlist. Prepared for it, use not confirmed by a record found: whiteboard, notepad, form, viewer (PDF), record, video, transcribe, klatch (group chat), tutor. Sources: docs/media-desk-reference.md sections 3 and 4; private notes of the preparation (general steps only; no names, places or results).

Proposed apps per stage: Rules: viewer, form. Idea: brainstorm (write privately, reveal, discuss, vote, next round with the shortlist), whiteboard. Plan: board, whiteboard. Build: the assistants, sprint. Demo: record, video, transcribe. Writing: notepad, viewer for a PDF. Check: the validator. Submit: the person. Look back: form, notepad.

Team mode: the challenge data file says solo or team. Team: Idea opens a brainstorm session, everyone writes and votes, a tie goes to a second round of only the tied ideas, and the team confirms the result. Solo: one person chooses from up to three ideas; no session is needed. The DEV New Year Challenge allows no teams, so our entry runs solo; prove the team mode on the stand-in challenge of acceptance 4.
Reuse the apps; build no new voting. brainstorm and whiteboard are not installed on the owner's computer; they come from the examples repository, so the guide must check for them and say what is missing. Voting is by browser and suits a cooperating group, not a formal election.

## Working together is part of the message (2026-12-30)

Owner, 2026-12-30, verbatim: "so bashy provides group/team apps to collaboration"

This confirms the reading above: the guide shows a team which bashy apps to work together with. Existing examples to reuse, all in dhnt/examples: team-space (form a group and share an app with it), brainstorm (ideas and votes), whiteboard (draw together), notepad and page (write together), board (tasks), klatch (group chat). Known limits: whiteboard has no read-only mode (todo 78bc2bb3f32b); klatch needs its own server; brainstorm voting suits a cooperating group. The guide names these limits where they matter.
Scope: links and a short "enter as a team" part in the guide, proven with stand-in people. No new app. Our own DEV entry stays solo, because that challenge allows no teams.
