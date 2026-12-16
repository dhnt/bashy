---
id: 32e7bb8b37ab
kind: feature
title: 'film: plan shot count and duration from a narration read'
seq: 4611
status: todo
priority: p3
labels:
    - film
created: 2026-12-16T03:30:11.603937Z
---

Problem: for a narrated video the length is unknown until the text is read aloud, so shot count and durations are guessed.

Behaviour: given narration text, film measures a read through the existing narrate door (local open-source route first) and sets the total duration and the number of shots from it before any image or animate stage runs. Depends on the story mode of Sprint 900 (s900-1).

Open source and licence: local route first; any code in examples/ is our own or permissively licensed, recorded at source.

Verification: a fixture-rod test that the measured duration sets the shot bounds.
