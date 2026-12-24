---
id: 9c1aabac0fd7
kind: bug
title: bashy git status refuses when a repository sets eol=crlf and file times changed
seq: 1798146000
status: todo
priority: p0
labels:
    - git
    - windows
    - release
created: 2026-12-24T21:36:11.152953Z
---

Seen in Sprint 973, release build of rc.60. In a checkout made by host git whose .gitattributes says *.ps1 text eol=crlf, bashy git status exits 1 (not supported by the pure-Go implementation) as soon as the recorded file times no longer match, for example after touch or a copy. Host git answers clean. bashy git clone also writes such files with LF, where host git writes CRLF. Cause: yoke git/autocrlf.go declines when text/eol attributes are set (eolAttributesSet). Wanted: honour text, text=auto, eol=lf, eol=crlf and -text on clone, checkout, add, status and diff, one test per attribute against host git. Repro: host clone of outpost, touch all files, bashy git status --porcelain. The message should also name the file and the attribute that caused the refusal.
