# Sprint 860 — pinned upstream starters

The owner narrowed the survey to cloning, building and minimal build/run DAGs.
The original evaluation and product stories are backlogged. Further shaping
belongs in future sprints. Skip slow setup and external database requirements.
Default to SQLite where a database is needed. Keep data, source checkouts
and build outputs outside the umbrella.

## Verification

The 22 original candidates and 21 replacement mappings share HyperFrames.
All 42 distinct repositories cloned. Of these, 32 have published starters
in [examples/dag](../bashy/examples/dag/README.md). The link in each DAG
pins the upstream revision. Each selected build passed and each DAG lists
build as a prerequisite of run. For interpreted and content-only projects
the build may be a package, syntax check or skill inventory. The basic
license screen covers upstream source, not bundled dependencies or weights.

Fresh starter checkouts ran Docling help and the security skill inventory.
The following ten recommendations were checked at different depths.

| Project | Verified |
| --- | --- |
| Uptime Kuma | Local SQLite initialization and authenticated dashboard |
| changedetection.io | HTTP 200 with local file storage and paused watches |
| InvenTree | Frontend build and HTTP 200 preview only |
| Browser Use, Docling, Pipecat, Scrapling, WhisperX | CLI help, without model execution |
| Open Notebook, Presenton | Python package builds only |

## Skips

Agent Desk had a frozen lockfile mismatch. OpenSeal required a newer Rust
compiler than the one resolved during build. Traccar lacked a Java compiler.
Survey Library lacked a root Rollup dependency. Shlink needed PHP and Composer.
Harly was interrupted during its build. Elmo and OpenCut Classic were skipped
under the resource and time limits. Billr and Django CRM built but require
external database setup for their application workflows.
