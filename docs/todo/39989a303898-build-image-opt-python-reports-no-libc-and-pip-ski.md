---
id: 39989a303898
kind: bug
title: Build image /opt/python reports no libc and pip skips Linux wheels for CrewAI
seq: 4907
status: todo
reporter: instance/048a683b-aba9-4ba5-8a0c-ceb14b000a9e
created: 2026-12-19T18:20:20.683752Z
parent: 852d9374d065
depth: 1
---

Sprint 937, S937.1 gate lane. Reported by the delivery manager at 18:17 UTC on 2026-12-19. Image bashy-build:v1.0.0-rc.52-go1.27.5, sha256:b7f5f35ed26f90c22a4048eb8f75858f8b2a80c1ef7c91c87020b8d4668b5efe. Python 3.12.8 under /opt/python.

Exact diagnostic from the thread: platform.libc_ver()=('',''). pip accepted neither manylinux nor musllinux wheels. Installing crewai==1.15.54 fell back to source builds requiring Rust and failed. This blocks the clean setup in minutes required by 852d9374d065. A blank libc_ver alone does not establish the cause of pip tag selection.

On a claimed gate lane compare the image Python and a glibc Python on bashy-base:ubuntu24.04. Record interpreter, libc and pip compatible tags. Demonstrate that supported binary wheels are selected for matching platform and Python versions, then verify the fenced CrewAI install from a clean sandbox. Keep the separate Alpine loader 404 and unstamped OCI launcher issues distinct.
