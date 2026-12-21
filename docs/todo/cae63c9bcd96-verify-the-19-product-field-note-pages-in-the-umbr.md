---
id: cae63c9bcd96
kind: task
title: Verify the 19 product field-note pages in the umbrella kb against current behaviour and graduate the ones that hold into bashy kb/defaults
seq: 4931
status: todo
priority: p1
created: 2026-12-20T11:36:40.816749Z
sprint: 946
sprint_id: fdc647e8-ad41-53a1-8fbb-a5ac649e2a47
sprint_title: Rewrite, compact and verify the 19 product field-note pages, then ship what holds in bashy's kb
---

Owner decision, 2026-12-20: rewrite and compact the pages and verify them first; run this as a sprint on the new dev machine (Sprint 946, uuid fdc647e8-ad41-53a1-8fbb-a5ac649e2a47). Nothing from these pages ships in bashy kb/defaults before that. Steps per page: (1) rewrite and compact it: merge overlaps with the page that already ships on the topic, drop sprint history, keep commands and error strings; (2) run every command it names on the current build, on the gate host where a container or the Windows host is needed; (3) delete what is fixed; (4) file a p0 for each legitimate flag still refused, and never word a gap as advice to avoid the flag; (5) add what remains with bashy kb add --dir kb/defaults in the bashy repo. The 19 pages are the ones added to docs/kb in umbrella commit 09cb5fced whose subject is bashy or outpost as a tool (shell built-ins, background jobs, Windows, outpost ssh and pairing, sharing and tokens, secrets and approvals, vendor agent CLIs, sprint seat and handoff, sprint assign and weave, weave merge, todo store, mb and inbox, browser and Gmail, apps and shaping, extending bashy, install and update, kb and media tools, Antigravity). The plan, sizes and judge are written at the review before start on the new machine.

## Input from the saved first-dev-box kb, 2026-12-21 (story c1ec622e)

The triage of the 169 pages saved from the first dev box (private repository dhnt/docs, kb-2026-12-20/TRIAGE.md) marked 11 pages keep-product. They are input to this story: rewrite, verify against current behaviour and graduate them with the 19, or drop them, by the same steps. Page names only; the content stays in the private repository until rewritten and scrubbed:

- `check-the-physical-link-before-blaming-distributed-slowness`
- `chromium-native-form-method-post-on-plain-http-lan-sends-origin`
- `codex-cli-in-plan-mode-never-writes-files-recover-from-codex-ses`
- `codex-wakeup-can-report-wired-for-the-wrong-config-directory`
- `force-agent-shell-bashy`
- `gh-secret-set-body-stores-a-literal-dash`
- `headless-agents-hang-on-the-macos-quarantine-popup`
- `inline-var-value-does-not-reach-same-line-var-args`
- `macos-rm-before-cp-when-overwriting-a-signed-binary`
- `stage-and-commit-with-the-same-git-engine-a-mixed-index-fails-to`
- `windows-unified-memory-gpu-rocm-10-per-allocation-and-per-proces`
