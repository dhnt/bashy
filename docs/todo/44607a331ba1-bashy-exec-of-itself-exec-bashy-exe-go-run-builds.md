---
id: 44607a331ba1
kind: bug
title: bashy exec of itself (exec "$BASHY_EXE" go run ...) builds for the process env GOOS after export GOOS= (in-process exec ignores the shell's exported empty value)
seq: 5009
status: todo
priority: p1
labels:
    - shell
created: 2026-12-21T21:44:27.69814Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic (first, before the certification freeze), then bashy git parity 2'
---

Sighting (rc.59 QA cross-build on the gate host Linux lane, 2026-12-21). Repro: a script run by bashy with the process env GOOS=windows GOARCH=amd64 does 'export GOOS= GOARCH= CGO_ENABLED=0' then 'exec "$BASHY_EXE" go run x.go' (x.go prints runtime.GOOS). Result: 'windows' (the binary ran through WSL interop), while the program's own env shows GOOS empty. Without 'exec' it prints linux; the same script under /usr/bin/bash prints linux. Same at bashy fbace1c (rc.59 re-freeze) and 48a218f (first rc.59 freeze): pre-existing. Effect: bash scripts/go-product.sh (used by scripts/build-bashy-artifact.sh) builds its productgo helper for the TARGET os when run under bashy with GOOS set, so a cross-build fails ('productgo: exec: "go": executable file not found in %PATH%' on WSL; exec format error elsewhere). Likely cause (to confirm): bashy's in-process fast path for exec of its own binary resolves the go toolchain env from the process environment, not the shell's exported variables; an exported empty value is treated as unset. Classification: product defect (shell exec env). Fix where exec-self builds the child env, with a test: exported-empty GOOS under exec must equal the no-exec result.
