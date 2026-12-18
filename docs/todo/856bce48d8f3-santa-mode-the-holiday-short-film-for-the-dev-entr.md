---
id: 856bce48d8f3
kind: task
title: 'Santa Mode: the holiday short film for the DEV entry, animatic then final'
seq: 4791
status: done
priority: p1
labels:
    - on-call-elf
reporter: claude-opus5.5
created: 2026-12-18T04:13:08.060609Z
due: 2026-12-22T00:00:00Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
closed: 2026-12-18T13:28:11.854705Z
closed_by: claude-opus5.5
---

Owner 12-17. Draft first: an animatic with placeholder stills, the OS voice and the real screen clips, for the owner to judge story and pacing. After the owner's go: illustrated family scenes with consistent characters, voices and music, rendered once. Every screen in the film is a real recording; only the people are drawn. Draft and final stay in the owner's private folder; publishing is the owner's action. Supersedes the command-line-only video; F4 (26c7b332d6a3) becomes the recording session for scenes 2, 3, 5 and 8 with the owner present.

Progress 12-18: owner reviewed drafts A to D. Draft D (2 min 32 s) has drawn family scenes with consistent characters (FLUX.2 klein-4B, Apache-2.0), voices (Kokoro-82M, Apache-2.0) and a music bed (ACE-Step), all run on rented GPUs through examples/gpu-box, under $1 in total; then five "How it works" slides and nine "Under the hood" slides limited to what examples/on-call-elf proved. Screens are still mock-ups; the cross-vendor relay into the elf waits on 99474739.
