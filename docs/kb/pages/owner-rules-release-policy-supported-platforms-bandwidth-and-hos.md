---
id: 01a2933c-5d9e-775a-87cd-f0af939d39cc
seq: 65
form: page
type: decision
title: 'Owner rules: release policy, supported platforms, bandwidth and host resources'
description: When a release may be tagged and by whom, what gates it and what never does, release speed targets, the supported platforms and install channels, and the limits on bandwidth and dev-box resources. WHEN preparing or tagging a release, cutting a release candidate, submitting to a store, planning POSIX certification, downloading something large, or starting a container on the dev box; keywords release, rc, tag, public beta, POSIX, store, Windows, bandwidth, podman.
tags:
    - release
    - posix
    - platforms
    - stores
    - bandwidth
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner rules: release policy, supported platforms, bandwidth and host resources

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states that there is no official v1.0.0 before POSIX
certification and operator approval, and that hosted changes ship on a release train.
This page keeps the rest.

## Who may release

- No release, tag or external submission without the owner's explicit go.
- bashy v1.0.0 waits for POSIX certification and store publication.
- A new release candidate is cut by a release sprint, never by a feature conductor
  (owner, 2026-12-03).
- When the owner is away during a release train, the release conductor decides what
  merges and when. Owner-only matters stay with the owner: guardrail overrides, paid
  runs, releases outside the train (owner, 2026-12-03).

## One coordinated release

- One coordinated release after the named sprints are done and tested. No interim
  release (owner, 2026-12-08).
- Before tagging:
  1. Every module is at its `main` or `master` head.
  2. Local branches are clean or removed.
  3. Everything is synced.
- Report once, after the close and the release.
- Fully gate the candidate locally before pushing the `-dev` tag. One GitHub release
  build per release. No side work during a release (owner, 2026-11-08).
- During a release push, follow-on changes need only build plus unit tests, plus minimal
  integration. No full gates for them (owner, 2026-11-17). Why: the candidate already
  carries full gate evidence.
- Test candidates locally first. Publish a release only once it is proven and the owner
  has given the go (owner, 2026-12-13).

## What gates a release

- The e2e gate runs before any hosted or bashy release (2026-11-19).
- Real-agent lanes gate a release: real vendor agents at or above a minimum band must
  pass from the public shapeware specs (owner, 2026-12-04).
- Known POSIX defects and the licensed rerun never block tagging a release. List them as
  known limits (owner, 2026-12-10).

## Speed

- Goal (owner, 2026-12-13): build and test each release binary in under 5 minutes. Tag
  to Latest in under 30 minutes. A longer step is a defect.
- Use parallel, host-sized builds. Run QA in parallel with the upload.
- Skip ceremony the release tool does not require, on the owner's call.
- Build-time target for a single command (owner, 2026-11-21): a warm rebuild under
  10 seconds, ideally under 5. `toolchain/` is exempt. The full gate runs only when the
  certified core changes.

## The first public release

- The first public release of the agents community is a public beta until POSIX
  certification and community tests. The version stays a release candidate
  (owner, 2026-12-07).
- The person's entry point is the vendor assistant they already use.
- Judge readiness by four use cases:
  1. classmates on a team assignment;
  2. bloggers and subscribers;
  3. business owners with employees and contractors;
  4. an individual retailer with a small inventory.
- Payment is out of scope.
- Frame release stories as "check the existing path, fix what fails".
- Followers use a vendor assistant. There is no classic reply path.
- A storefront starter lives in `examples/`.

## POSIX certification

- Certification must pass on the first submission (owner, 2026-12-16):
  - no submission with an unconfirmed item;
  - every non-pass result, workaround and procedural doubt gets a written answer from
    the certifying body first;
  - fixes in the project's own shell and utilities are the right route.
- Never claim coreutils "certified" before certification.
- Never imply that a named person endorses dhnt.

## Stores and listings

- No store or listing submission before real use (owner, 2026-12-02).
- A new browser extension version is not uploaded to the stores straight after tests.
  Install it on the dev box first so the owner uses it in real work. Upload only on the
  owner's go (owner, 2026-12-06).
- Account isolation is p0 and gates any public listing (owner, 2026-12-08). See the hub
  and outpost page.
- Listing sprints get no feature stories.

## Platforms and install channels

- bashy supports Windows, macOS and Linux only. Skip aix and other non-targets unless
  POSIX requires them (owner, 2026-12-10).
- Every documented bashy workflow gives the same result on Windows, macOS and Linux
  (owner, 2026-11-10). Why: group members on mixed operating systems must each be able
  to do any task.
  - No "Windows follow-up".
  - One tool everywhere.
  - Doctor-style checks fail with an install line. They do not degrade.
  - Handle CRLF and relative paths in shared files.
- Homebrew, Scoop and winget channels are not supported.
- Do not propose package managers, signed installers or editor and IDE integrations as
  gaps. The install is "tell your assistant: set up bashy from LINK"
  (`docs/plan-effortless-install.md`) (owner, 2026-12-13).

## Bandwidth

- Ask the owner before any large upload, bulk download, fresh clone of a large
  repository, or image pull (owner, 2026-12-13).
- Never re-download (owner, 2026-11-19):
  - `GOPROXY=off` for local builds;
  - pull images only when missing;
  - build test binaries locally and ship them over the LAN.

## Dev-box resources

- Container VMs and the podman machine: on a small or shared machine,
  prefer a test host you own; on a capable one, run them locally (owner,
  2026-12-21, replacing a 2026-11-21 ban that was the first dev box's
  resource limit). Either way, stop a VM you started when you are done:
  an untracked VM once held 8 GB of memory for days.
- Temporary leftovers: list, announce, delete. Never delete Go caches while runs are
  active (owner, 2026-12-07).
- Starter commands on an empty machine are built into bashy, at the minimum only
  (owner, 2026-12-07).
