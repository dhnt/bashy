---
id: 96d995960a98
kind: feature
title: 'A bashy player: play an audio or video file in the browser, from this computer or from the person''s online storage'
seq: 4669
status: todo
priority: p2
labels:
    - media
created: 2026-12-16T09:03:48.349502Z
---

Problem (owner, 2026-12-16, while reviewing generated clips): showing a result with the operating system's opener is not portable. On the dev box, opening a .wav started the system music app, which asked the person to sign in to a store account. There is no bashy way to say "play this to the person".

Behaviour wanted, in the owner's words: a simple player using the browser, for audio and video, that works on every OS with no dependency on the OS (bashy is all you need); and it can work in Duet/dots when needed, by uploading the file to the person's online storage and playing from there; it could integrate with Google Drive when the person signs in with Gmail.

Sketch, to be checked against prior art before any story (rule of 2026-12-16): one verb that takes a file and opens a loopback page with an audio or video element (the record example already serves a loopback page with a playback element); a storage route that puts the file in the person's own storage (the existing drive command) and returns a link the person's surface can play; the same record for terminal, web and assistant views.

Prior art to read first: examples/record (loopback page, playback), bashy viewer (view-only loopback reader), bashy drive, bashy ui parts, bashy cast and show-app.

Workaround used on 2026-12-16: `bashy browser tabs new file:///PATH` plays a local file with the browser's built-in player.
