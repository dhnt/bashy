---
id: c62a8fe0dfaf
kind: feature
title: 's900-1 film: a story mode with no song; music is added at assembly'
seq: 4606
status: todo
priority: p2
labels:
    - film
created: 2026-12-16T03:26:47.702893Z
sprint: 900
sprint_id: bcbd0383-6094-5932-8947-6bd800dd71c8
sprint_title: 'film: videos without a song, and shots that continue from the previous clip'
---

Problem: bashy film (bashy/examples/film/film.bsh) only makes music videos. A storyboard needs a song and lyrics, shots are timed to lyric lines, and each clip is driven by the sung audio. A narrative video with no song cannot be made.

Behaviour:
- A storyboard may omit the song and lyrics. Each shot then carries its own length in seconds; no song, transcribe or lip-sync stage runs.
- The animate request for such a shot has an image and a prompt and no audio. Clips keep their own ambient sound when the provider returns any.
- An optional music bed is muxed under the cut at assembly, from a file the storyboard names or from the existing song door with an instrumental prompt. No music is the default.
- draft, lock, final, status, QA, cards, the spend refusal and --dry-run work as they do today. A storyboard with a song behaves exactly as before.

Scope limits: no new verb, no second pipeline, no change to the door contract beyond audio being optional for animate. Narration, cover and description text, and image-aware prompt rewriting are not part of this story.

Open source and licence (owner, 2026-12-16): any code that lands in bashy/examples is our own or from a permissive licence (MIT, BSD, Apache-2.0 or similar), read at source and recorded with URL, licence and date in the change. Nothing is copied from a non-permissive project. The default route stays local and open source (route oss), as film does today; a commercial route is opt-in with --yes.

Known dependency: no registered local provider animates an image without audio. animate-echomimic is audio-driven, animate-prerendered replays takes, and the Wan 2.2 probe (examples/oss-rods/animate-wan-spike.bsh) is experimental and unregistered. This story is accepted on the fixture rod and the still-and-pan fallback; a real local clip needs the backlog todo for a local image-to-video provider.

Verification: GOWORK=off go -C examples/film test ./... with new cases on the fixture rod: a songless draft, lock and final (stage order shows no song or transcribe stage, durations match the shots, stream layout with and without a music bed); every existing test stays green unchanged.
