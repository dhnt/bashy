---
id: 0edabb5d064c
kind: bug
title: 'A Muse agent seated in a room cannot speak: ''missing meta credentials'' although the worker check says signed in'
seq: 4677
status: todo
priority: p1
labels:
    - meet
reporter: claude-fable5.2
created: 2026-12-16T11:24:17.462046Z
---

Seen 2026-12-16 on the dev box, room 69 (facilitated, opened through 'bashy meet serve'): every turn of muse-spark1.3 returned '(muse-spark1.3 unavailable this turn: missing meta credentials: run muse login or set META_API_KEY, or save credentials at HOME/.config/muse/auth.json)'. 'bashy agent workers' on the same host reports muse ok ('Muse browser sign-in recorded locally'), and a Muse pool worker ran a sprint the same day. So the room's turn launch does not see the sign-in the worker path uses (likely the config directory or login-session environment). Gemini and Codex spoke normally in the same room. Fix: a room turn launches a tool with the same sign-in environment as a worker; the unavailable line names the fix that applies. Test with a stand-in tool whose sign-in lives in a config directory.
