---
id: e4baf6cb6cc2
kind: bug
title: dag as a separate program does not hold '# Writes only'
seq: 1798146290
status: todo
priority: p1
created: 2026-12-30T00:06:44.552677Z
---

`bashy dag` runs inside bashy, and there `# Writes only: FILES` in a target is held. When dag runs as a separate program (a `dag` that somebody has shaped, or the developer setting BASHY_ADAPTERS_ROOT), a target with `f=other; touch $f; true` writes the other file and ends with 0: the limit is passed over without a word. Built-in commands such as mkdir are missing there too when PATH holds only bashy.

Seen 2026-12-29 in the full tests on Linux: TestWritesOnlyBodies and TestReceiptRunsTheGateStepsOnAFrozenTree are red with the setting, green without it (Mac and Linux).

Wanted: the separate program holds the same limit, or refuses a target that names one. Check: both tests also pass with BASHY_ADAPTERS_ROOT set to the checkout.

Compared with rc.63 (2026-12-29): the separate way to run dag is the same there. The limit itself is not: '# Writes only' came on 2026-12-27 (aea2877cc), after rc.63, where the line is only a comment and nothing holds it. So for a replaced dag nothing got worse, but the promise is new in rc.64. Named in the known limits of rc.64; to be repaired in the next release.
