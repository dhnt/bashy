---
id: 457e5e9fc8dc
kind: bug
title: 'bashy native git: checkout ignores .gitattributes eol (writes LF where host git writes CRLF), and status refuses a tree that needs eol conversion (''not served by the native git engine'')'
seq: 5020
status: todo
priority: p1
labels:
    - git
created: 2026-12-21T23:45:39.768176Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

Root cause of the rc.59 dist failure (todo 5e046548), proven 2026-12-21 on the gate host in the locked build image (bashy rc.52 native git). outpost's .gitattributes has '*.ps1 text eol=crlf'. A host-git clone checks out .ps1 files with CRLF (install.ps1: 406 CRs, 27535 bytes); a bashy-git clone of the same commit writes LF (0 CRs, 27129 bytes): checkout parity defect. The release driver copies the source tree and pins every mtime to the commit time, so status must compare content; for the CRLF files that needs the eol filter, and native 'git status --porcelain' answers 'not served by the native git engine; retry with --external=true' (exit 1), which fails Go's VCS stamping ('error obtaining VCS status'). Bisect: removing .rev files, repacking to one pack, pruning loose objects, minimal config and metadata, and a natively rebuilt index all still fail; only the working-tree bytes differ. A bashy-git GitHub clone of outpost 0360ad18 stamps OK under the same copy+pin. Fix: native checkout applies text/eol attributes like host git, and native status serves eol-normalised comparison (or compares the clean-filtered content), with tests against host git on a repo with '*.ps1 text eol=crlf'.
