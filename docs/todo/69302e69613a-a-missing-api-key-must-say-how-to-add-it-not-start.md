---
id: 69302e69613a
kind: bug
title: A missing API key must say how to add it, not start a self-repair with other agents
seq: 5127
status: todo
priority: p1
labels:
    - self-heal
    - zcode
created: 2026-12-23T22:27:38.777147Z
---

Owner report, 2026-12-23: bashy zcode on a machine with no GLM key. The tool's setup stopped with "ZCODE_API_KEY: no stored API key for the selected ZCode model". chat then ran bashy fix, which probed agents of several vendors, printed a screen of llmbudget warnings and delegated the "repair" to a Codex agent. That agent diagnosed memory pressure, which was not the cause. The owner read the other vendors' names as zcode running on their models.

A missing key is known before launch and no agent can repair it.

Acceptance:
- Check the selected model's key before starting the tool. If absent: stop, name the model and the key (never a value), and give the command that adds it on this machine, including the case where the machine has no vault sign-in yet.
- No self-repair for a missing key or a missing sign-in. A test proves no agent is probed.
- When a repair does start, say in one line that another agent is repairing the tool, and that the tool itself still uses its own model.
- A new machine has a supported way to receive one key from the owner's other machine, with the person's approval and without an agent seeing the value; or the error says there is none and what to do instead.
