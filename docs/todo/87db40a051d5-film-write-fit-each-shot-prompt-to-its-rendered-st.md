---
id: 87db40a051d5
kind: feature
title: 'film write: fit each shot prompt to its rendered still'
seq: 4609
status: todo
priority: p3
labels:
    - film
created: 2026-12-16T03:30:10.500704Z
---

Problem: film write drafts shot prompts from the brief without looking at the image the shot starts from. An image-to-video clip takes its opening motion from the first frame, so a prompt written blind can ask for a pose or scene the still does not show.

Behaviour: after the stills exist, a write kind rewrites each shot prompt against its still through an image-understanding text provider, keeping the shot's intent and changing only what contradicts the image. Before and after prompts are saved as film write does today.

Source of the idea: a public tutorial on chat-driven video generation (first frame is the reference image; adapt a borrowed prompt to your own image). Related: Sprint 900.

Open source and licence: local open-source route first; any code in examples/ is our own or permissively licensed, recorded at source.

Verification: a fixture-rod test that the rewritten prompt is applied by shot index and other storyboard fields are untouched.
