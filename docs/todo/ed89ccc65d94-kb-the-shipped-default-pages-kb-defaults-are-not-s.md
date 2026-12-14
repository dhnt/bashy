---
id: ed89ccc65d94
kind: bug
title: 'kb: the shipped default pages (kb/defaults) are not served on the dev box: ''bashy kb show <default slug>'' and ''kb search'' in user scope miss every default page, although the pinned source checkout has them'
seq: 4373
status: todo
priority: p1
labels:
    - kb
created: 2026-12-14T07:42:31.579788Z
---

Found 2026-12-13 in the Sprint 851 dev-host delivery smoke, after 'bashy update' installed 9a0eb8a. From a directory outside any repo: 'bashy kb show working-rules-for-agents-who-decides-what' and 'bashy kb show create-a-shapeable-app-from-a-brief' both report not-found in ~/.bashy/kb, and 'kb list' shows neither, while the pinned checkout (~/.bashy/src/github.com/qiangli/bashy at 9a0eb8a2) has both pages under kb/defaults/pages. examples/defaults says the default pages are read automatically as a read-only ring after the user's own pages. So shipped rules (including rule 7, just enough, no spree, Sprint 851) do not reach agents on this host through kb. Not a Sprint 851 regression: the second page predates it. Root cause first: which path the defaults ring reads on this host, and since when.
