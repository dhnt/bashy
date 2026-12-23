---
id: c78c7d12b42b
kind: feature
title: 'Hub side of directory items: accept, search and withdraw signed item records'
seq: 5123
status: todo
priority: p2
labels:
    - marketplace
created: 2026-12-23T21:44:26.416871Z
---

Found reviewing Sprint 939 (2026-12-23). The client, contract and fake hub are done (748f453db7b9); the hub has no route for items yet, so publish and search work only against the fake.

Follow the public wire contract in bashy/docs/contracts.md, section Directory items. Planned outside this public repository; merged to dev only, ships with a release train.

Also, in the client: the item publish, withdraw and search errors say what is wrong but not the command that fixes it (sign in, a missing file, a bad price).
