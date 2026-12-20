---
id: 01a2933c-6b0b-7269-9ad6-276b6c5c809b
seq: 89
form: page
type: fact
title: 'Apps and shaping, field notes: starter shape, managed builds, who may shape, incidents'
description: 'Records what every starter app has in common, why a shaped app must build from its own directory, who can shape a site and what each tier sees, what incident repair needs, and the verbs for sites, voice shaping and the daily page. WHEN creating, registering or shaping an app, a managed build fails on a `replace`, `shape wish` wants an agent, a visitor gets "Sign in required." or "Queued as a request for the owner", or auto-repair does nothing (keywords: app add --type shaped, app new, starter, facets.json, X-Bashy-Facet, mod proxy, shape wish, shape scope, shape release, shape incident, shape-feed, site.bsh, voice, bashy today)'
tags:
    - apps
    - shaping
    - starters
    - console
    - facets
    - sites
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:40Z"
---

# Apps and shaping: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Shipped runbooks own the procedures: `create-a-shapeable-app-from-a-brief`,
`shapeware-lift-app`, `shapeware-source-from-spec`, `shapeware-spec-from-plan`,
`shapeware-operate-from-dag`, `handle-issues-in-a-shaped-app` and
`add-your-apps-from-your-assistant`. This page records facts and traps around them.

## Start from a starter

- To create an app from a brief: copy the nearest starter with `bashy <starter> source DIR`.
  Use `bashy app new` only for show-only pages. Verify the 11-item bar in
  `create-a-shapeable-app-from-a-brief`, then report the choices you made instead of
  asking.
- The starters are today, artisan, professional, storefront, household and club.
- To add support for an app or service, use the existing mechanism, not new code:
  `bashy apps add/build` (also `discover/suggest/shape/list/check`) and
  `bashy commands add/set/show/verify/rm`. The thing added is a Bash# skill-script with
  data out.

## The shape every starter shares

- Content is data.
- Agent JSON output plus `dhnt.order/v1` receipts.
- A `.bsh` command embedded in the binary with full CLI parity, and `--passcode-stdin`
  for MCP use. A starter without an embedded `.bsh` command is reachable only from a
  source checkout.
- A `cli_test.go` that goes through every verb.
- Catalog app data verbs share one grammar: `--json` passthrough, `--dry-run` manifests,
  `<APP>_URL` (loopback) plus `<APP>_TOKEN`. They publish through the shared
  `publish-outpost` helper in `examples/desk/kit/outpost.bsh`, login-required by default.

## Console-hosted starters and facets

- They carry `cmd/server/facets.json` and `facets.go`, CRUD at `/api/{kind}` and
  `GET /today.json`. This makes one app with a facet per participant, pluggable into
  Today.
- The console sends `X-Bashy-Facet`, `X-Bashy-Principal`, `X-Bashy-Circle` and
  `X-Bashy-Groups` on every app request (opt-in `"data": "app"`).
- The headers are trusted only when `BASHY_APP_ADDR` is set. Standalone, the passcode
  means owner.

## A shaped app builds from its own directory

- `bashy app add --type shaped` builds from the app directory alone. The console builds
  from the app's extracted tree.
- A `go.mod` `replace` to a sibling directory (`../kit`) breaks the managed build. It once
  produced an incident page plus automatic repair spend. `app add` refuses escaping
  replaces.
- Publish shared code as versioned modules through the local Go module proxy:
  `bashy mod proxy publish`, then `require` them. Builds use `GOPROXY=<local>,direct`
  (shaped and verifier builds use `GOPROXY=file://`) with `GONOSUMDB`/`GOPRIVATE`.

## Registering apps in tests

- `bashy app add` wrote the user's `.config/bashy/apps` whatever `BASHY_HOME` or
  `XDG_CONFIG_HOME` said (todo 02a0c1f8). Tests that register apps pollute the real
  registry. Do not register apps from tests.
- Remove a host-config tile with `bashy app rm NAME`, per host.

## Who can shape a site

- Every visitor, anonymous included, gets personal browser-only wishes.
- The site MCP tool `shape_wish` admits only the owner and member tiers.
- A circle member without shape scope gets "Queued as a request for the owner".
- Anonymous and signed-in non-members get "Sign in required."
- The owner sets per-app scope with `bashy shape scope`: view (share), edit, shape.
  Approve is owner-only. The served site follows only the owner's line; a member's change
  is a verified candidate that the owner approves.
- Any existing project becomes shapeable through the recipe `shapeware-lift-app`.

## Shaping verbs

- Reshape a command or app that does not fit:
  `bashy shape wish`, then `verify`, `preview`, `approve`.
- `bashy shape wish` on the CLI needs `--agent`. It does not use the console's
  `--shape-agent=AGENT:MODEL` flag, which is set with `bashy service set apps --exec ...`.
- Voice shaping installs through
  `examples/shaping/voice/voice.bsh status|install|enable|disable|doctor --json`. In
  `shaped.json`, `genie.voice: false` opts out.
- Voice auto-detects per open: a secure context plus
  `SpeechRecognition.available({langs, processLocally: true, quality: "dictation"})`,
  never a browser-version test. On-device recognition is desktop-only (no Safari, no
  Chrome on Android, no iOS). Phones need HTTPS and host transcription. iOS Home-Screen
  web apps cannot use `webkitSpeechRecognition`. Desktop Linux has no OS dictation.

## Incidents and the unattended field loop

- Console incident repair needs `bashy app serve --shape-agent`. A local `shape incident`
  only records.
- Auto-repair needs a named base release first: `shape release APP REV`.
- Unattended field loop:
  `shape-feed APP --source gh:OWNER/REPO#LABEL --agent AGENT --apply`, run from a
  `bashy schedule` job. Every unattended source auto-activates with rollback.

## Sites

- Site template:
  `bashy --bashsharp bashy/examples/shaping/site/site.bsh init DIR --title T --origin URL --owner O --module <module path>`
  with verbs init, render, serve and check. One renderer produces an HTML fragment,
  Markdown and JSON; the revision is the content hash.
- `bashy mcp serve --transport http` serves stateless Streamable HTTP at `/mcp` with
  `--outpost` identity auth. An owner-set MCP endpoint lets an agent use a
  shaping-enabled site with no binary download.
- What agents read on a site (measured 2026-11-23): no shipped agent probed `/llms.txt`,
  `/.well-known/*` or `rel=alternate`. Every agent reads the body it receives, and several
  CLIs send `Accept: text/markdown`. Hidden markup is stripped by converters. Open the
  Markdown twin with a visible `## For agents {#agents}` block. Tailor the representation
  only; never gate.

## Today

- `bashy today` is the daily first page: a summary of counts plus the command or link to
  each full app (for example sprint stats lead to `bashy sprint board`).
- Ask for more detail with `bashy shape wish today "..."`.

## Small app verbs

- `page` (`examples/desk/page`) is one live group page of blocks over the desk apps.
  `page open` prints links, a QR code and a join code. `?view=display` is the projector
  face. `--anonymous` hides handles. The LAN door needs the explicit `--lan` guard. Under
  standalone `page serve` a same-origin `embed:` of a sibling has nothing to load; use
  inline `book:` or `note:` blocks or the sibling's own link. Runbook:
  `run-a-class-or-meeting-on-one-page`.
- Forms: open exactly the URL that `form add` prints (it may carry `#invite=`; a bare
  `?id=` cannot be joined on a fresh server) and parse the key from the `ownerKey:` line.
  Run `wait` with `--timeout` and `FORM_KEY`. Check which server holds `127.0.0.1:18107`;
  a custom app may own it and take the form into its store. One review is one form.
- Show a report to a person with `bashy viewer add --session S -f FILE` (loopback URL).
  `bashy viewer` needs `bashy viewer serve --dir DATA`, with `VIEWER_ADDR=127.0.0.1:PORT`
  and `VIEWER_DATA=DIR` set for the server and its clients. Books are not found otherwise.
