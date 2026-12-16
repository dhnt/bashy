---
id: 81504a4f6156
kind: feature
title: 's900-2 film: a shot can start from the previous clip''s last frame'
seq: 4607
status: todo
priority: p2
labels:
    - film
created: 2026-12-16T03:26:48.544803Z
sprint: 900
sprint_id: bcbd0383-6094-5932-8947-6bd800dd71c8
sprint_title: 'film: videos without a song, and shots that continue from the previous clip'
---

Problem: every film shot is animated from its character portrait or still, so consecutive shots cannot form one continuous scene. Image-to-video providers cap a clip at about 10 seconds; the common way past that is to start each segment from the last frame of the one before.

Behaviour:
- A shot may be marked as continuing the previous shot (one storyboard field). For such a shot, film extracts the last frame of the previous shot's rendered clip with the registered bashy ffmpeg and sends it as the animate request's image, in place of the still.
- The first shot cannot continue; validation says so and names the fix. A continuing shot renders after the shot it follows, so those shots are not rendered out of order or in parallel.
- A final uses the last frame of the final's own previous clip, not the draft's. Re-rendering one shot through --takes re-renders the continuing shots after it, or refuses and names them.
- The extracted frame and its sha256 are recorded in the render manifest.

Scope limits: frame extraction only, with ffmpeg already required by film. No new provider, model or dependency. Works in both the song mode and the story mode of s900-1; it does not depend on s900-1.

Open source and licence (owner, 2026-12-16): any code that lands in bashy/examples is our own or from a permissive licence (MIT, BSD, Apache-2.0 or similar), read at source and recorded with URL, licence and date in the change. Nothing is copied from a non-permissive project. The default route stays local and open source (route oss).

Verification: GOWORK=off go -C examples/film test ./... with new fixture-rod cases: the continuing shot's request image is the previous clip's last frame (sha256 match), the validation error for a first shot marked as continuing, the final using its own previous clip, the --takes behaviour; every existing test stays green unchanged.
