---
id: 01a2933c-6553-76a7-884f-c2e61ef55f5d
seq: 79
form: page
type: gotcha
title: 'Outpost pairing, satellite attachment, upgrade and published apps: field notes'
description: 'Records how an outpost pairs once and attaches to satellites, who owns a host paired through an invite, how to upgrade an outpost over ssh, and the traps of publishing apps through a satellite (URL form, 401 delay, login-required apps, CSRF). WHEN pairing or attaching a host, `outpost satellite attach` answers 409 host_exists, an upgrade reports "stale upgrade candidate", or a published app answers 401, 403 or 404 (keywords: outpost register, satellite attach, detach, upgrade --from, rollback, apps add, require-login, /matrix/h/, daemon.log, service install)'
tags:
    - outpost
    - satellite
    - pairing
    - upgrade
    - apps
    - publishing
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# Outpost pairing, satellites, upgrade and published apps: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

Shipped runbooks own the procedures: `set-up-outpost-install-pair-publish-apps-and-keep-a-host-private`,
`outpost-install-check-fix-upgrade`, `pair-first-then-connect-your-assistant` and
`satellite-sharing-model-one-owner-mutual-membership-pair-with-your-own-account`. This page
adds what went wrong in the field.

## Pair once, attach many

- An outpost pairs once, with the hub, under the person's own account. Satellites are
  attachments: `outpost satellite attach`. Attaching to several satellites works.
- Never use a second pairing code for a satellite. Pairing on a satellite split identity
  and forced a daemon per profile. Treat satellite pairing and `outpost-profile` as legacy.
- `outpost register --code C --name N --no-input` redeems a host invite code unattended.
  Check the HTTP status of the invite mint before redeeming.
- The outpost installer installs no service by default. Opt in with
  `outpost service install --power`.

## Who owns a host paired through an invite

- A host paired through a satellite owner's invite is owned by the satellite owner, not by
  the person at the machine. The owner reaches containers, models, files and meet there
  without the OS password. Sharing is host-owner only, and only the satellite owner mints
  codes.
- To limit that, on the host run
  `outpost builtins set --service ...=off --shell off --desktop off --clipboard off`.
- Avoid scoped pairing codes. They auto-share services across the scope.
- People who should own their machine pair it with their own account and join as mutual
  members.

## `attach` answers 409 `host_exists`

A legacy host row, or a master assignment, exists under another owner. As that owner:

1. Exchange a master token that holds `satellites:delegate` at
   `POST <sat>/api/v1/tokens/exchange` (scopes `hosts:read,hosts:write`).
2. `DELETE <sat>/api/hosts/<h>?confirm=<h>&purge=true`
3. `POST <master>/api/satellites/unassign {satellite_id,host_name}`
4. Attach again.

Never transfer a satellite that still has legacy pairings. Transfer re-owns those host
rows.

## Detach and re-attach

- `outpost satellite detach` followed by `attach` rotates the token.
- An outpost with its last attachment detached shows "Not yet configured", has no `/mcp`,
  and `stop` does not stop it (outpost todo cffa6201).

## Legacy profile instances

- Where a host still runs `outpost-profile` instances, traffic for a satellite reaches the
  host through that satellite's profile instance, not the main daemon. The profile holds
  its own copy of each app.
- After `bashy llm self-service on`, re-run `outpost-profile up NAME --app llm`.
- Related verbs: `llm self-service on|off|status`, `llm key DOOR_URL` (stored as the
  owner-only door grant).

## Upgrade an outpost

- Use `outpost upgrade --from <release asset url> --sha256 <sum>` over plain `outpost ssh`.
  `outpost ssh exec` kills it mid-download and leaves a stale `.upgrading`.
- On a slow host, download elsewhere, copy the binary and run `outpost upgrade --local`.
- The ssh session drops when the daemon re-execs. "remote command exited without exit
  status" means success. Re-check status afterwards.
- A first-try "stale upgrade candidate" means a concurrent or orphaned `outpost upgrade`
  process.
- `upgrade --direct` failed with "resolve latest release: unexpected EOF" on old daemons.
- The prior binary is kept for `outpost rollback`.
- A daemon restart drops in-flight sessions. Upgrade between worker runs.
- Outpost versions are rolled out for compatibility with the hub. `bashy self update`
  updates bashy only; `bashy self install` swaps outpost too.

## Publishing an app

- A public app: `outpost apps add NAME --scheme http --port P` with no `--require-login`.
  It is served anonymously at `<satellite endpoint>/matrix/h/<host>/app/<name>/`.
- A new public app returns 401 for up to about 2 minutes until the app list refreshes,
  then 200. A removed app returns 404. Wait and re-probe before calling it broken.
- The app name `api` is reserved.
- POSTs to a satellite-published app need an `Authorization: Bearer` header, or the CSRF
  check answers 403. Never put a credential in a URL.
- `outpost apps add --url` dropped the URL path (recorded 2026-11, todo ce971c6f).

## Login-required apps and identity

- Outpost serves login-required apps only through the tunnel ingress and signs identity
  only for tunnel-ingress requests. A scratch or test outpost answering on loopback
  refuses them.
- For a scratch outpost export `OUTPOST_INGRESS_TRUST_LOOPBACK=1`, or route tests through
  the tunnel ingress.
- A satellite-proxied app sees an identity only for a JWT signed by that satellite. A token
  from another tier shows up as anonymous. A cookie-less, Bearer-less POST is refused by
  the satellite's CSRF check.
- A member needs an account token with `satellites:delegate` (this enables
  `POST <sat>/api/v1/tokens/exchange`) plus one browser sign-in to that satellite.
- App access between hosts uses tokens, never an OS password. `outpost connect` and
  `outpost outbound connect` prompt for the remote OS password; that is host elevation,
  not app identity. If members hit the elevation gate on a `require_login:true` app, run
  it `require_login:false`. Members are still stamped through the satellite.

## Ports and disk

- A satellite binds its tunnel on port+1. A TLS front must not use port+1; use for example
  port+5.
- The outpost `daemon.log` was unbounded (it reached about 10 GB; bug filed 2026-11-23).
  Truncate it when a host runs out of disk.

## A team app hosting pattern that worked

- A separate small host runs outpost as a non-root user (systemd unit, rootless podman)
  and is attached to the satellite.
- A Bash# push-to-deploy watcher runs there. Teams only push to GitHub; the host pulls.
- Each team gets a repository from a template with `dag.md` steps
  `steps/setup/run/test/deploy/status/logs/rollback/url`.
- Measured: first deploy 7 minutes (image pulls), update 6 minutes, rollback 49 s. A
  crash-on-start build was kept out of traffic with a reason.
- A GitHub deploy key can sit on one repository only, and an organization can have deploy
  keys disabled (`deploy_keys_enabled_for_repositories`). Keep one key per repository.
- `bashy dag help` is dag's own help, never a step named `help` in your `dag.md`. Name the
  listing step `steps` and make it the default.

## Loom replication between hosts

- Primary loom, then `bashy loom replica add` (push mirror), then a second loom started
  with `bashy loom start --expose`.
- Builds run in `bashy oci --connection <name>`, never in a separately installed podman.
