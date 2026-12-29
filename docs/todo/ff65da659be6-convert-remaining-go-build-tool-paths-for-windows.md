---
id: ff65da659be6
kind: bug
title: Convert remaining Go build tool paths for Windows environments
seq: 1798146196
status: todo
priority: p3
labels:
    - windows
created: 2026-12-28T15:27:50.99967Z
---

Review native path conversion for CC, CXX, AR, GOBIN, and the -modfile value inside GOFLAGS when Go fences invoke the toolchain on Windows. These settings predate the Today path repair and are outside its current scope.
