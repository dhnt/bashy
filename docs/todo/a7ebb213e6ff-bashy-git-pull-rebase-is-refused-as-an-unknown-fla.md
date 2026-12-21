---
id: a7ebb213e6ff
kind: bug
title: bashy git pull --rebase is refused as an unknown flag
seq: 4980
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T14:42:07.155112Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'bashy git parity 2: legitimate git forms the native engine refuses'
---

Seen 2026-12-21 (feedback item fb-04230b7d9f26; triage allowed by precedent, approval d30f3ed5). An agent ran 'git pull -q --rebase' in the umbrella before pushing a todo commit. bashy git answered 'no flag of this command is close to --rebase' and nothing ran; host git through 'bashy git --external=true' did the pull. --rebase (and -r, --rebase=false|true|merges|interactive, --no-rebase) is documented git-pull behaviour (git-pull(1)). Owner rule: a refused legitimate flag is a p0 product defect. Fix the applet: serve pull --rebase natively, with a test per spelling against host git's documented behaviour. Until it is served, delegate to host git with an exit status that stops a script. Never advise agents to avoid the flag.
