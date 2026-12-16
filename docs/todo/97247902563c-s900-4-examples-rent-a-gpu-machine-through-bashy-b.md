---
id: 97247902563c
kind: feature
title: 's900-4 examples: rent a GPU machine through bashy brev (start, run a job, fetch results, delete)'
seq: 4650
status: todo
priority: p3
labels:
    - film
created: 2026-12-16T05:56:09.435664Z
sprint: 900
sprint_id: bcbd0383-6094-5932-8947-6bd800dd71c8
sprint_title: 'film: videos without a song, and shots that continue from the previous clip'
---

Problem: the dev box and the Windows test host have no NVIDIA GPU, so GPU examples (image-to-video, lip sync, song) have no routine place to run. On 2026-12-15 the Sprint 900 proof ran on a rented machine by hand: register the tool, sign in, create, copy a script, run, copy results back, delete.

Behaviour: one Bash# example in examples/ that does those steps as verbs: doctor (tool registered, signed in, organisation and balance), up NAME (cheapest type meeting a VRAM floor, with a fallback list), run NAME SCRIPT (detached, with a log to follow), fetch NAME PATH, down NAME (delete and confirm none remain). A spend cap and a maximum lifetime are required arguments of up; down runs on exit of a wrapped job. The Brev command-line tool (MIT, pinned release with sha256 per platform) is used as a registered bashy tool, never bundled.

Facts from the proof: the sign-in needs the person once (password and authenticator code); the remote user and home differ by provider, so paths come from the machine, not a constant; a pkill pattern that matches the remote shell's own command line cuts the connection; long waits must run detached on the machine and be polled.

Open source and licence: the example is our own code; record the tool's source, licence, URL and date. Check the provider's terms on automated access before bundling.

Verification: fixture tests with a fake brev on PATH for each verb and for the refusal without a cap; one real up, run, fetch, down on the credit with the owner's go.
