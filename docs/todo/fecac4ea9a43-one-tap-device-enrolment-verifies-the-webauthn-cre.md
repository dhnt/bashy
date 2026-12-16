---
id: fecac4ea9a43
kind: task
title: 'One-tap: device enrolment verifies the WebAuthn creation response (server challenge) and the device registry sits behind an OS boundary agents cannot write'
seq: 4615
status: todo
priority: p2
created: 2026-12-16T03:33:42.906742Z
---

From Codex security review of 6571a4450693 (finding 4, partial 2). Today: session enrolment is same-origin and phone keys need owner acceptance with a 64-bit fingerprint compare, but possession is not proven at enrolment and a same-uid process can write devices.json (pre-existing limit for all ask state). Fix: server-issued registration challenge + attestation check; registry owned by the outpost service account.
