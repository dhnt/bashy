---
id: 11b466509957
kind: feature
title: A steer returns a delivery state (delivered, turn started, refused and why) in its record
seq: 5046
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:57.111569Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

A steer returns a delivery state in its record: delivered, turn started, or refused and why. Today steer answers "queued" and some sends return nothing at all.
Derived from the retrospective (story 1):
- When the session gate detector blocks a steer, the refusal names that cause and the next command (relates 9264e6ceb8f2: the detector took an agent's own prose for a credential prompt).
- A decision or instruction carries an id: a repeat shows as a duplicate, and a later one visibly supersedes an earlier one (instructions crossed and were rewritten underneath a session).
- mb send/post carries the same delivered/read state as steer.

Acceptance (added after the supervisor read the filing):
- Each instruction has an id; a repeat of the same id is dropped (not delivered twice); a later instruction can name the one it replaces (both managers received duplicates, and one handover crossed its own cancellation).
- Each steer names the brief revision and identifies what it replaces. The receiver acknowledges the revision it applied.
- For a delivered steer, the delivery state distinguishes a line that started a new turn from one that arrived during an active turn.
- The session’s approval mode is set at start. A decision sent through chat cannot answer a tool approval prompt.

### Exit delivery feedback (df59b001af99)

Two remote exit requests reported `sent` without indicating whether they were waiting behind an active turn. Neither had a corresponding timeline event. Typing `/exit` directly into the busy session gave no visible acknowledgement. These feedback defects apply whether the session queued or lost the requests.

- For every command sent to a busy session, tell the sender the session is busy and record a timeline event for the request and its eventual outcome.
- Show the person at the keyboard when a typed `/exit` is pending.
