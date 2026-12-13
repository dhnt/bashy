---
id: f72fccb4cb2f
kind: task
title: 'Core freeze after POSIX certification (owner 12-13: ''core will stay unchanged once posix certified. for any change, new certification is required''). Core = bash engine (qiangli/bash), Bash# front, builtins, required POSIX coreutils, as listed in bashy docs/command-tiers.yaml core. Add a merge-time guard: a change touching core sources (or a pin bump of the engine/coreutils) is flagged ''recertification required'' and cannot be accepted silently; the certified baseline (commits + evidence) is recorded once certification lands. Yoke/optional levels are outside the freeze.'
seq: 4325
status: todo
priority: p2
created: 2026-12-13T18:30:22.581563Z
---
