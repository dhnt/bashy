---
id: cce42ffb9af7
kind: bug
title: 'bashy video: a long video fails on the inline media limit with no fallback'
seq: 4612
status: todo
priority: p1
labels:
    - video
created: 2026-12-16T03:30:12.226031Z
---

Observed 2026-12-15 on the dev box: bashy video with a prompt naming a 16 minute online video. The provider (agy:video) downloaded the 720p file, tried to attach it, and failed: "request inline media budget exceeded: request media exceeds limit 25165824", exit 3, no answer. The work was only possible after the caller wrote into the prompt: do not attach the media, download the subtitles as text and read those.

Expected: when the media exceeds the inline limit, video falls back without being told: subtitles or transcript as text when they exist, else sampled frames plus transcribed audio, and says in its answer which basis it used. The error, if it still fails, names the cause and the next command to run.

Verification: a test with a fixture over the limit that returns an answer marked as subtitle-based or frame-sampled, and exit 0.
