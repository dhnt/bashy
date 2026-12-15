---
id: 6880b3fdb935
kind: bug
title: 'S885.1: seated steward: director inbox pass fails [not-steward] although caller is the live holder; supervise duty exits 1; supervisor holds about 1.5 cores; steward inbox hangs on a vacant seat'
seq: 4491
status: todo
priority: p0
labels:
    - steward
reporter: claude-fable5.2
created: 2026-12-15T17:03:45.019546Z
sprint: 885
sprint_id: e59ef8d5-56b6-5aa3-8c73-293a46973b62
sprint_title: 'Steward supervisor: healthy when seated'
---

Seen 2026-12-15 on the dev box, build 3a190bb, steward seated correctly as codex-gpt6.3-astra at epoch 8 (holder equals --agent). (1) About every 30 seconds the session log has: 'bashy meet: director: [not-steward] caller does not hold the steward link: caller=codex-gpt6.3-astra configured="" live_holder=codex-gpt6.3-astra liveness=live' then 'director inbox pass failed: exit status 1'. Caller and live holder are the same name, yet it is refused; configured is empty. (2) duty-runs.jsonl: supervise exit_status 1 in 3 seconds, no error text kept; the log near it says 'steward supervise: 3 of 123 store(s) not read'. A failed duty should leave its error where steward duties shows it. (3) The supervisor process stays at 145 to 160 percent CPU while idle; a 3 second sample shows JSON decoding, directory reads and garbage collection; the log gets an llmbudget warning every 2.5 seconds, which suggests a full reload on a short timer. (4) bashy steward inbox never returns on a vacant seat with unread mail (todo filed earlier the same day). Related, same area: todo 718b23daca4d (start seats the caller, not --agent). Root cause first, per the repository rule: record the cause on this story before any fix.
