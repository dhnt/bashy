---
id: 8fe2e376ff47
kind: task
title: 'S891.7: compliance record for every bundled example that touches a proprietary service or non-permissive open source: terms, credentials, no copied code, name and marks, card data, test data, recheck date'
seq: 4544
status: todo
priority: p1
labels:
    - rod
    - compliance
reporter: owner
created: 2026-12-15T19:30:11.13007Z
---

Owner, 2026-12-15: a Bash# skill-script bundled with a dhnt bashy release must not breach the vendor's licence or terms. Spec: docs/plan-student-startup-integrations.md, 'Before an example is bundled in a release' (seven checks). Read each vendor's current developer or API terms and mark or brand rules at the source and record URL, document date and date read. An example is not bundled until its record passes; until then it stays in the repository, unlisted for release. A release check refuses a bundled example with a missing, failed or stale record, and the error names the record to complete. An unclear term is not decided by an agent: the example stays out and the question goes to the owner through bashy approve request. Not legal advice.

Amended 2026-12-15 (owner): Stripe and PayPal were only examples. The rule is general: every bundled example that touches a proprietary service of any kind, or an open-source project under a non-permissive licence (copyleft, source-available, field-of-use limits), needs a passing record. For non-permissive open source nothing of the project is copied, linked or bundled; the script calls a copy the member installed. All nine examples of S891.4 are in scope; payment is read first.

Amended 2026-12-15, later (owner): dhnt bashy is distributed, so licence requirements must be met; a hard requirement, not a guideline. Enforce it in the existing blocking gate, not a new one: the release target receipt-license runs scripts/verify-license-gate.sh (bashy repository), which today covers shipped Go modules only. Extend that gate to every bundled skill-script: a missing, failed or stale compliance record fails the release.


Reopened 2026-12-28 at the owner's word, p1 in the backlog, after Sprint 891 closed. To be settled before the release v1.0.0-rc.64: either each bundled example has a passing record, or it is not bundled.

Checked 2026-12-29 on bashy 4420d2fe, for rc.64. (1) No example is packed into a release: the program embeds only toolchain, yoke, bundled and an index of names. Bundled holds bashy's own parts; the board's source is MIT, checked at install; the apps part carries public facts and links about well-known services, no client for them. Go modules are covered by the existing gate. (2) But the index names 43 examples, so they are listed. Those that call a proprietary service: google (4 commands), freelancer, paypal, payment-options (Stripe), freehand (AWS), on-call elf (one model vendor). None has a compliance record; klatch and the transcribe group still need a licence look. (3) The gate does not check records yet. Under the owner's rule they must be unlisted until a record passes. Smallest way for rc.64: leave these names out of the index with one list and one test that refuses a listed example that calls an outside service without a record; the examples stay in their repository and keep working when added from there. Records follow later, one per vendor.

Second finding, 2026-12-29. Besides the index there is a second list: the default commands of bashy-defaults, which every computer gets set up. It names examples too, also without records. Clearly in scope: song-suno, image-chatgpt, animate-kling (they operate the vendor's web page in a browser), song-, image-, animate-replicate, tavily, brave, serper, chrome (installs Google Chrome). In scope through ffmpeg (LGPL/GPL; it calls the copy the member installed): film, film-lipsync, showcase, media, record, song-acestep, narrate-local, transcribe-whisperx, animate-prerendered. Need a look (model or code licence, or which services they reach): image-klein, animate-echomimic, translate-ollama, satellite-provision, club-notify, share-docs, workflow, triage, and search-claude, -codex, -agy, -muse, which call the member's own vendor tools. The neutral doors (image, song, email, drive and so on) name no vendor, but most have no provider left when these go. They have been in public test releases before.

Measured 2026-12-29 in empty homes with the published bashy 4420d2fe and a private copy of the default list without 16 rows (those that use an outside company, and the five whose model or code licence is not read); the real list is unchanged. Update: all 16 stay registered and the whole command list is byte for byte the same; their scripts stay in the source checkout because the examples repository keeps them. (Tested with today's list as the old state, not with an rc.63 program.) New computer: 59 commands instead of 75, none of the 16. Without any provider every neutral door still says what is missing and what to do: search names its three keys (this list is in bashy itself, not in an example), image, plan, email and drive name the member's own assistant tool, narrate and animate name uv and ffmpeg; song names only replicate-media, a tool record that the defaults add outside the list: it must go too, and then song says that no provider declares it and how to add one.
