---
id: 3954e85ddb28
kind: enhancement
title: 'film: prompt style templates for shots (timed script, broad strokes, one line)'
seq: 4610
status: todo
priority: p3
labels:
    - film
created: 2026-12-16T03:30:11.04483Z
---

Problem: a film shot has one free-text prompt and no guidance on how to write it. Three styles suit different shots: a second-by-second script for choreographed action, broad strokes for a busy background, one line for simple motion.

Behaviour: film init and film write offer the three styles as templates (a shot field naming the style, and the drafting request carrying it), documented in the film README with one example each. No change to rendering.

Related: Sprint 900. Verification: a fixture-rod test that the style reaches the drafting request; README examples.
