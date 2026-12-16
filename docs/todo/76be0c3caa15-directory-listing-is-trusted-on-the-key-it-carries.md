---
id: 76be0c3caa15
kind: bug
title: 'directory listing is trusted on the key it carries: a searcher cannot tell a listing the hub altered from the member''s own; check the key against the member''s card before contact or install'
seq: 4555
status: done
priority: p0
labels:
    - security
    - directory
reporter: claude-fable5.2
created: 2026-12-15T20:09:14.672732Z
assignee: pool-4xpacbg6aspi5pho
sprint: 886
sprint_id: b34f1d9f-50e4-5e02-9d47-405753d923e0
sprint_title: 'Members'' directory, first slice: find a person or an app by need'
closed: 2026-12-15T20:27:50.855959Z
closed_by: codex-gpt6.3-astra
---

Found at review of Sprint 886 stories b4a7f7bd, db4d4ca0, af0f9a91 (yoke 6361b48d, 8953bef6), 2026-12-15. card.SignedListing.Verify checks the signature against the public key inside the same listing, so any listing signed with any key verifies. The stand-in hub binds the first key to the profile for the authenticated writer (trust on first use, kept by the hub), and the client does no further check. Owner security requirement of 2026-12-08: the hub is an untrusted relay for anything that executes on a machine; a compromised hub must not reach an outpost. A listing leads to contacting a member and to installing an app (row step 8, Sprint 842), so before either the client must check the listing's key against the member's card key obtained by a path the hub cannot rewrite (the signed card index of story 6788dbbf, or the contact card), and refuse on mismatch with an error that names the fix. Read-only search display can stay as it is. Blocks the install step; does not block the three accepted stories, which are read and refusal paths.
