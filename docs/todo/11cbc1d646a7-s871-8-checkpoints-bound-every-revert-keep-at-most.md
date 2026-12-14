---
id: 11cbc1d646a7
kind: feature
title: S871.8 checkpoints bound every revert; keep at most three
seq: 4437
status: done
priority: p1
created: 2026-12-14T18:46:25.099729Z
assignee: codex-12cbb120
sprint: 871
sprint_id: 5a0c86d0-e881-5925-9344-b964ddf61461
sprint_title: 'Proactive genie: act, announce at first access, instant revert, retire what is never used'
closed: 2026-12-14T19:15:30.467278Z
closed_by: claude-opus5.5
---

Owner idea 2026-12-14, design in docs/plan-proactive-genie.md story G8 (KISS/MVP). A checkpoint is a release named through shape release (semver). shape restore and undo go only to a kept checkpoint or the last known good version; anything else is refused with the checkpoints listed and the command. At most 3 checkpoints are kept (owner-shapeable); a new one prunes the oldest from the restore list and deletes its retained build; git history is never rewritten. The data-readability refusal (checkReadable) stays. Test: checkpoints 1.0.0, 1.4.8, 4.0.2 with active 4.0.3-dev: 4.0.2 and 1.0.0 restore, 0.9.99 and 3.1.0 are refused with the fix; a fourth checkpoint prunes the oldest and its build; git history unchanged.
