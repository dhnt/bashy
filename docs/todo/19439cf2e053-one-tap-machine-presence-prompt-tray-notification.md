---
id: 19439cf2e053
kind: task
title: 'One-tap: machine presence prompt (tray/notification + OS presence check) for person-only requests raised while no browser is open'
seq: 4614
status: todo
priority: p1
created: 2026-12-16T03:33:42.429104Z
---

Follow-up of 6571a4450693 (yoke s898-onetap 611d5fb8). Route 1 currently = the board page on this machine with a platform passkey (Touch ID / Windows Hello via WebAuthn UV). Missing: a tray/notification that opens that entry when a person-only request is raised, and making CLI 'approve allow' by a human at a terminal require the same presence proof for person-only requests (today it does not; unchanged, not weaker than before). Verify with stand-in authenticator in sandbox.
