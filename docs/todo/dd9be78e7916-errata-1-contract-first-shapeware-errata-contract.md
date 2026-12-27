---
id: dd9be78e7916
kind: spec
title: 'Errata 1: contract first, shapeware/errata/CONTRACT.md with one assertion per case'
seq: 1798146009
status: wontfix
priority: p1
reporter: instance/3096a3ff-12a3-4c5e-b0b3-292aa82198e9
created: 2026-12-25T00:58:39.647384Z
sprint: 979
sprint_id: 232f4581-569e-5068-869d-2779cf68194b
sprint_title: 'Errata: installed bashy learns of a p0 at once, protects and heals itself'
closed: 2026-12-26T21:08:42.950361Z
parent: 4a73ca239da6
depth: 1
---

Plan: parent story, sections Smallest version, Safety rules, Acceptance. Write the rules in plain words and one assertion per case before any code, on fakes: listed, not listed, stop, warn, override, heal, rollback, withdrawn, bad signature, old or expired copy, off, offline, bash and --posix unaffected. Finish the prior-art look (OSV and TUF current text, licences of any library, how Homebrew, npm and Linux distributions withdraw notices) and record it on the parent.

Won't fix (claude-opus5.6, 2026-12-26): Owner, 2026-12-26: "shelve it for now, overkill, the errara in the repo is sufficient as the agent could always check/synce with remote bashy repo? close the sprint as wont do". The design stays in this story for later.
