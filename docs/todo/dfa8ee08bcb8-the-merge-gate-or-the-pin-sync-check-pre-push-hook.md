---
id: dfa8ee08bcb8
kind: bug
title: 'The merge gate (or the pin-sync check / pre-push hook) resolves only the default-tag module graph, so a pin bump that leaves go.sum incomplete for the bashy_engines or embed_runner graphs passes merge and fails at release (rc.55 receipt govulncheck: missing go.sum for yoke pkg/oci, external/otel). Add GOWORK=off go list -tags containers_image_openpgp,bashy_engines -deps ./cmd/bashy (and embed_runner where the embed is staged) to the merge-time check.'
seq: 4317
status: todo
priority: p1
created: 2026-12-13T17:22:24.39943Z
---
