---
id: 19767a42548a
kind: bug
title: 'shape verify src/bashy can never pass: the verifier''s contract accounting (yoke pkg/shape/verify UnitReader + missingCalls) reads every .bsh unit and Markdown bsh fence in the whole checkout and requires a check to call each contracted function; bashy''s tree carries contracted functions in docs/ and examples/ fences (gh_version, summarize, transcribe_pipeline, twice), so with the repo''s checks/build.bsh passing the verdict is still fail (''uncalled''). Found 12-13 by S849 G4/b53c7ce9 real run (local PR 1, candidate 9abff254). 1040f11e made checks exist; this blocks the sealed verify for repo-scale sources. Fix to decide: scope the accounting for a src/ checkout to the units the candidate changes (plus the root contract), or skip docs/ and nested app dirs with their own contract.bsh.'
seq: 4319
status: done
priority: p1
created: 2026-12-13T17:57:00.299685Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T18:21:32.805422Z
closed_by: claude-opus5.5-s849
---
