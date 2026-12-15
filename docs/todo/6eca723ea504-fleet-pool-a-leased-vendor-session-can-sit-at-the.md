---
id: 6eca723ea504
kind: bug
title: 'fleet pool: a leased vendor session can sit at the tool''s folder trust prompt while the handoff reports it delivered'
seq: 4464
status: done
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T05:24:15.097249Z
closed: 2026-12-15T06:18:58.609168Z
---

Found 2026-12-14 on the dev box, installed bashy 2332f4a, isolated BASHY_HOME with the real codex sign-in, binding codex:gpt-6.3-astra (model entry added in the sandbox store; the embedded catalog has no gpt6.3-astra yet although the codex CLI default is gpt-6.3-astra).

Worked: bashy sprint handoff 1 --to band:L4 --vendor codex --reviewer SEAT -m BRIEF started one codex session on demand, recorded it leased, and after the prompt was accepted codex answered the brief (READY). sprint take + sprint end stopped it in 2s; pool empty, no process left.

Gap 1: the lease ran in a directory codex had never seen, so codex showed 'Trust this folder?'. The handoff still returned 'handoff to pool-ID: pending' and the session was recorded leased, with the brief typed behind the dialog. Nothing reported the gate; bashy chat steer --enter refuses while the trust gate is visible (correct), so an unattended lease in a new checkout stalls. Wanted: Start or the handoff detects the visible gate and either answers it under the owner's approval rule or fails loudly with the command that grants it.

Gap 2: that handoff took 63s wall time before returning; the fake-agent path takes 3.5s. Not traced.

Gap 3: session logs for the sandboxed BASHY_HOME were written under the real home's .bashy/sessions/logs, not under BASHY_HOME.
