---
id: 40f77edb7586
kind: bug
title: 'Windows: a quoted compiler or -modfile path does not reach the Go tool in Windows form'
seq: 1798146243
status: todo
priority: p3
created: 2026-12-29T09:22:29.052754Z
---

Shell, pathconv/execenv.go. CC="/c/Program Files/x/gcc.exe", CC='ccache /c/x/gcc' and GOFLAGS='-modfile="/c/my dir/a.mod"' stay in shell form; the Go tool then says that it cannot start or open them. Plain paths work since ea63272 (story 2c6409f67d54). Found by review, not by a user; nothing wrong is built, the build stops with an error. Accept: split like the Go tool does, with a test for each form.
