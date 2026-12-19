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

Sprint 937 gate lane, S937.1. Manager report at 18:48 UTC on 2026-12-19. On the official build image bashy-build:v1.0.0-rc.52-go1.27.5 (sha256:b7f5f35ed26f90c22a4048eb8f75858f8b2a80c1ef7c91c87020b8d4668b5efe), Python 3.12.8 returned the following.

    podman run --rm --cap-drop=ALL --network none --entrypoint /opt/python/bin/python3 localhost/bashy-build:v1.0.0-rc.52-go1.27.5 -c 'import platform,sysconfig; print(platform.libc_ver(), sysconfig.get_platform())'
    ('', '') linux-x86_64

In a clean venv from this interpreter, pip install crewai==1.15.54 found no compatible manylinux or musllinux wheels. Source builds of maturin and Rust dependencies failed with puccinialin rustup-init FileNotFoundError. This blocks the quick setup in requirement 852d9374d065. Diagnose how pip determines the compatible platform tags. The empty libc string alone does not establish causation.

Control on official bashy-base:v1.0.0-rc.40 (sha256:cfd66860c047f167a62b32627e576cf65c277c01686e23c809473b6593de02d5), Ubuntu 24.04.4 LTS. No system Python. The default provisioned 3.15.0 is outside CrewAI 1.15.54 support. With bashy uv python install 3.13, Python 3.13.16 reported ('glibc', '2.39'). pip 26.2.1 returned 1147 compatible tags beginning cp313-cp313-manylinux_2_39_x86_64. CrewAI installed from wheels with exit 0.

Verify on a claimed gate lane that supported wheels are selected in the intended runtime and the fenced example installs from clean state. Keep the separate loader 404 and unstamped OCI launcher issues distinct.
