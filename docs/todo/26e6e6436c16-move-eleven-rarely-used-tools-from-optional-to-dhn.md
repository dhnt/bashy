---
id: 26e6e6436c16
kind: feature
title: Move eleven rarely used tools from optional/ to dhnt/examples; each still runs by name
seq: 1798146060
status: done
priority: p2
created: 2026-12-25T20:58:55.883679Z
assignee: pool-kjfsijgwvmotofsu
sprint: 987
sprint_id: e842fc68-2197-58ad-9825-0418c6a89bfe
sprint_title: 'Examples in their own repository: bundled/ stays with bashy, the rest is fetched when used'
closed: 2026-12-26T17:59:05.963517Z
closed_by: pool-kjfsijgwvmotofsu
---

Done by Sprint 990 S990.3 (bashy 7378f93d4; dhnt/optional 73cc11d77681), checked by claude-3e9e1541 at bashy b49c7dba022f: all eleven live in dhnt/optional, own tests 11/11; none in the default list or --all, help NAME finds them (TestOptionalHelpFindsAllMovedVerbs, TestOptionalFrontDoorRunsLinkedWithoutGoOrCache). karmadactl downloads and prints v1.19.0; the other ten run the vendor program from PATH or say how to install it, nine matched rc.61 with stand-ins. Not proven: a real mosquitto run (only its not-found error, same as rc.61). No version check exists for the ten, as in rc.61.
