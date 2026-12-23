---
id: 9e8109a9a1ff
kind: feature
title: 'sphere: run a bashy command and steer a live agent session on a peer, so SSH is not needed for control'
seq: 4940
status: todo
priority: p3
labels:
    - sphere
reporter: claude-fable5.2
created: 2026-12-20T21:45:04.059967Z
---

Backlog from Sprints 955 and 956 on 2026-12-23. Replaced for now by work sessions as a service (351235777dd6).

## Original scope (background only)

Owner direction 2026-12-20: bashy sphere should be the preferred way for one host to reach agents on another host on the same LAN. Today sphere offers mesh, shard, pool, peers, chat and status: messages and pooled inference. Listing, steering or starting an agent session on a peer goes over the outpost's SSH server (port 2222) with 'bashy chat sessions|steer' run remotely, and the peer's MCP endpoint is loopback-only and reached through an SSH port forward. Wanted: the same control over the mesh, peer-direct, with the approval chain kept. Prior art and security pitfalls to record before dispatch (a remote instruction into a live session is the injection case). kb: reach-an-agent-on-another-outpost-on-the-same-lan-sphere-ssh-and.
