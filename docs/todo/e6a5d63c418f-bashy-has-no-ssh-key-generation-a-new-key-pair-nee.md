---
id: e6a5d63c418f
kind: feature
title: bashy has no SSH key generation; a new key pair needs the host ssh-keygen registered as a bashy command
seq: 4967
status: todo
priority: p2
labels:
    - ssh
reporter: claude-opus5.5
created: 2026-12-21T11:37:17.544859Z
---

Seen 2026-12-21 on the new dev machine, making the SSH key for fleet access (story 200fcfa2 row 2). No bashy verb generates a key pair ('bashy ssh-keygen: command not found'; bashy outpost ssh authorize only manages given public keys). Used as the bashy-only rule says: 'bashy commands add ssh-keygen --set exec.0=/usr/bin/ssh-keygen --set effects.0=write', then 'bashy ssh-keygen -t ed25519 ...'. Wish: a native verb (pure Go, crypto/ed25519 with golang.org/x/crypto/ssh marshalling, both BSD-3) that writes the private half 0600 and prints only the public half, for example under bashy outpost ssh, so a host with no OpenSSH can make its key. One sighting; nothing built on one sighting.
