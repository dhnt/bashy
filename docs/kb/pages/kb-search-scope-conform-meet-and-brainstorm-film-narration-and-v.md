---
id: 01a2933c-6cbf-7b90-9936-285cdaba5fb9
seq: 92
form: page
type: gotcha
title: 'kb search scope, conform, meet and brainstorm, film, narration and video upload: field notes'
description: 'Collects short notes on tools that have no other page here: which kb rings a search reads, the conform judge''s verbs and quirks, meet and brainstorm verb traps, film audio timing, text-to-speech respelling and YouTube upload prerequisites. WHEN a kb page is not found from the current directory, a conform run is flaky or slow, a meet poll invalidates every ballot, lip-sync audio is 3 seconds early, a voice misreads a word, or a video upload is refused (keywords: kb search, kb context, conform spec check, conform mutate, conform resolve, BASHY_HINTS, meet open, poll, brainstorm, film draft, shots.tsv, TTS, youtube-upload)'
tags:
    - kb
    - conform
    - meet
    - film
    - narration
    - video
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:40Z"
---

# kb, conform, meet and media tools: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## kb: which ring a search reads

- `bashy kb search` and `bashy kb show` are per repository. A page shipped in one
  repository's kb is found only with the working directory inside that checkout. From a
  superproject root it does not appear.
- `bashy kb context --for "..."` reads the repo and host rings. Plain `kb search` reads one
  ring.
- The shipped shapeware pages (`shapeware-lift-app`, `shapeware-source-from-spec`,
  `shapeware-spec-from-plan`, `shapeware-operate-from-dag`) are readable from any
  repository after `bashy src fetch bashy`.
- Rebuild a page index with `bashy kb --dir kb/defaults index`. Do not commit the journal
  file it creates.
- Search the kb before reporting that a task has no agent route.

## conform: the behavioural judge

- `conform` is the judge for shaped apps; `bashy conform` is a pass-through. bashy's own
  batteries are `selftest`.
- `conform spec check <surface>` is the static check. It verifies retired assertion text
  by sha256; tampering returns rc 1 with "Original sha256 does not match".
- Retire an assertion, never by hand:
  `conform resolve <contract> NEW --supersede OLD [--part f --restated-as ID] --by owner --ruling '<verbatim>' --date YYYY-MM-DD`
- Placeholders in assertions are only ID, PORT, TIME and KEY.
- Run conform with `BASHY_HINTS=off`. Hints make it flaky. conform reads stdout before
  stderr and drops bashy hint lines, so assert a hint through a cited go test instead.
- `conform mutate` is slow (tens of minutes serially). Parallelise with
  `--shards N --shard K`, 0-based (`i % N == K`), each shard with its own `--dir` and a
  fresh home.

## meet and brainstorm

- Headless `meet open` needs `--owner <agent>` and `</dev/null`.
- `contributions`, `poll`, `converge` and `close` take the meeting ID, not the room
  number.
- Poll choices must be bare keys. A choice written "key: description" makes every ballot
  invalid.
- A live session on the roster gets a headless proxy ballot that can contradict it.
- The registered `bashy brainstorm` exposes only serve, status, backup, stop and test. The
  card verbs are on the server binary's `cli` subcommand or `/api/action`.

## The sprint board names its slow sources

- Read the board's own warnings before profiling it. It names any source that took over
  2 s, for example "dag: slow source, took 6.2s".
- When timing a console, measure twice with a fresh process, and confirm the old process
  is gone and the port is free (see the page on background jobs).

## film: cut audio from the song, not from the film

- A `film` render's `film.mp4` is title card (`cards.secs`, default 3 s) plus scored body
  plus end card. Storyboard cut times and `lock/shots.tsv` are song-relative.
- Cutting take audio from `film.mp4` at those times shifts every slice 3 s early, and lips
  follow the wrong words.
- Cut from `drafts/NN/song/song.wav` at the locked bounds, or reuse
  `drafts/NN/shots/NN/audio.wav`.
- Before a long render, verify each slice with an RMS-envelope cross-correlation against
  the song. A match scores above 0.65, a miss below 0.1.

## film and media verbs

- `agg` takes several `--font-dir` values and a full family list.
- `film write` drafts text.
- `film draft --locked --takes` assembles prerendered takes, reusing the locked draft's
  song, timing and portraits. This gives a local zero-cost draft and a commercial final
  from one locked storyboard.
- Shipped pages: `make-a-narrated-video`, `mock-up-a-video-before-final-production-animatic-and-proof-slice`,
  `stage-the-open-source-models-for-film-and-media-drafts`.

## Narration: respell what the voice misreads

- For text-to-speech narration, respell words the voice misreads in the spoken text only.
  Subtitles keep the real words.
- Recorded with macOS voices: "elf" and "elves" (respell `ellf`, `ellves`), "go live" and
  the adjective "live" (respell `go lyve`, `lyve`), and product names.
- No vendor agent CLI has headless TTS (measured 2026-11).

## A demo-video recipe that worked

- bashy `examples/video` plus a headless-Chrome frame composer plus `say` narration.
- Use a throwaway `BASHY_HOME` and two users on separate origins.

## Publishing a video

- Publish with `bashy google youtube-upload`.
- The YouTube-only credential needs the granular-consent checkbox ticked at sign-in, and
  YouTube Data API v3 enabled in the OAuth client project.
- Runbook: `publish-a-video-to-youtube-and-link-it-from-an-app`.

## Cloud CLIs that prompt

- `gcloud dns ...` hangs without `CLOUDSDK_CORE_DISABLE_PROMPTS=1` and a timeout.
- `aws login --profile <p>` from an agent needs `--region <r> </dev/null`.
- See `work-with-cloud-providers-safely-do-aws-gcloud-azure`.
