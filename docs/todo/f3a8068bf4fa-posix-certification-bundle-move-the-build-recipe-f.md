---
id: f3a8068bf4fa
kind: task
title: 'POSIX certification bundle: move the build recipe from the Ubuntu-based build image to the bashy build image'
seq: 4726
status: todo
priority: p2
labels:
    - posix
    - build
    - independence
created: 2026-12-17T01:26:02.707955Z
---

Found 2026-12-16 while rebuilding the candidate bundle for a licensed Profile D run. The bundle recipe (private harness kit, scripts/build-profile-d-bundle.sh, which runs build-split-cert-artifacts.sh and cu-cron-reference-rebuild.sh) only runs in the older Ubuntu-based build image. In the current bashy build image it stops at once. Measured differences:

- git: the recipe calls plain `git` (rev-parse, show -s, status --porcelain). The bashy image has no git command, and bashy's built-in git refused `git --version` ("not served by the native git engine"). Either the recipe calls `bashy git` for the three reads it needs, or the applet gains them.
- dash: the two cron proof scripts are run with /usr/bin/dash. The bashy image's /bin/sh is bashy in strict POSIX mode. Decide whether the proof may be driven by our own shell, and record why dash was chosen if it must stay independent.
- C compiler: the recipe compiles the signal launcher and links the Go builds statically with gcc against glibc. The bashy image has clang 21 targeting musl. A bundle built there is a different binary (static musl), so it needs its own full licensed run before it is a certification candidate.
- Go toolchain: the Ubuntu image carries go1.27.4 and now fetches go1.27.5 as a toolchain module because the sources require it.

Done when the bundle builds in the bashy build image with no host tool, the recipe and image digest are recorded in the sealed manifest as today, and a licensed run on that bundle is compared by test purpose name with the last run on the Ubuntu-built bundle. Not before the current certification candidate is settled: changing the C library and the candidate fix in one step would make a result impossible to attribute.
