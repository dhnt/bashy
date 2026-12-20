---
id: 01a2933c-6439-7937-89d6-ccd58b4c927d
seq: 77
form: page
type: gotcha
title: 'bashy on native Windows, field notes: paths, PATH, long-lived jobs, WSL and PowerShell'
description: 'Collects the traps met when running bashy and its tools natively on Windows: MSYS-form paths, the native PATH, first-use provisioning, jobs that must outlast a session, WSL lifetime and PowerShell argument handling. WHEN a Windows bashy command cannot find a file, a Go adapter fails its first-use build, a detached job dies, or a PowerShell call loses arguments (keywords: windows, /c/ path, C:/ path, cygpath, pwd -W, PATH, WSL, Start-Process, schtasks, powershell, podman machine)'
tags:
    - windows
    - paths
    - powershell
    - wsl
    - shell
    - podman
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# bashy on native Windows: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped page `windows-native-first-wsl-only-with-a-recorded-reason` states the rule
(native first). This page collects traps met while following it. For remote work through
outpost see the field notes on outpost ssh and scp.

## Paths: drive form, never MSYS form

- A Windows bashy binary reads a `/c/...` path as `C:\c\...`. Give `BASHY_HOME` and other
  paths in Windows form (`C:/...`).
- `cd && pwd` canonicalisation yields `/c/...` (MSYS form). Go and native tools root that
  on the current drive. This once made every Go adapter's first-use build fail, because the
  adapter cache path (`$HOME/.cache/bashy/adapters`) arrived in MSYS form.
- Convert to drive form before handing a path to a native program. Use `pwd -W` or
  `cygpath -w`. bashy 802c5f40 and later export `BASHY_ADAPTER_CACHE` in drive form.
- Always use `$env:USERPROFILE` in PowerShell. Never hand-type a profile path.
- Run native executables directly with forward-slash paths.

## PATH stays native

- bashy on Windows keeps PATH native: `C:/...;...`, separated by `;`. There is no MSYS
  translation.
- Prepend with `;` and a drive-form directory.
- A bare `curl` or `python3` on PATH does not run under bashy. bashy ships its own `curl`
  verb. Register a host binary under another name (`bashy commands add curl-host ...`).
- `command -v` and `type` do not see in-process applets, so a skill-script `has=jq` probe
  fails on native Windows. Do not declare `has=` for a tool bashy ships in-process.
- `timeout` cannot start an extensionless launcher (todo e4d40017).

## First use is slow

- The first `bashy gh`, `npm` or `uv` on a fresh home provisions for about 3 minutes. Do
  not give it a short deadline.
- Adapter verbs compile from source on first use. See the page on install, update and the
  adapter cache.

## `bashy-defaults apply` picks the first bashy on PATH

- On Windows `bashy-defaults apply` registers whichever `bashy` is first on PATH and
  fetches the source pin into `$BASHY_HOME/src/bashy`. A test build is silently replaced by
  the installed one.
- Put the build under test first on PATH.
- For a dev-version binary, point `BASHY_ADAPTERS_ROOT` at an existing source tree to
  avoid a fetch, or extract the build's tree over the fetched source.

## A job that must outlast the session

- Write a `.cmd` file and start it hidden, then poll its log:
  `powershell.exe -NoProfile -Command "Start-Process -FilePath cmd.exe -ArgumentList '/c X.cmd' -WindowStyle Hidden"`
- Use Windows-form paths (`cygpath -w`) in the PATH the `.cmd` sets.
- Console programs launched through `schtasks` hang. Do not use it for console tools.

## WSL

- A WSL distro stops when no session remains. A job started detached there (`setsid`, `&`,
  `nohup`) dies when the ssh session closes.
- Run a long job as one foreground remote command inside a local background task:
  `... bash -lc '... bash script.sh < /dev/null'`.
- Or start with `setsid nohup` and keep back-to-back polling sessions open until the job
  writes `rc=`.
- On a Windows host, `bash` resolves to WSL (as root when reached over outpost ssh), not to
  a native shell. The native shell is the bashy binary.

## PowerShell argument handling

- `Start-Process -ArgumentList` splits arguments that contain spaces.
- PowerShell drops empty-string arguments. A Windows hop drops empty args too: ship argv as
  a `%q`-quoted file and read it on the far side.
- Multi-line here-strings do not survive a remote call.
- `Expand-Archive` chokes on big zips. Use `tar.exe`.
- Win32-OpenSSH cannot bind unix listeners.
- `ssh.exe` is at `C:/Windows/System32/OpenSSH/ssh.exe` and may not be on PATH.

## Telemetry variable that breaks probes

- Sessions on a Windows outpost host exported a scheme-less
  `OTEL_EXPORTER_OTLP_ENDPOINT`. It breaks `2>&1` probes. Unset it, or set
  `OTEL_SDK_DISABLED=true` for the call.

## Containers on Windows

- On a Windows host with no `podman.exe` on PATH, use `bashy oci`.
- Restore a stopped machine with `bashy oci machine start podman-machine-default`. Leave
  it rootless.

## Composing Bash# tools that must run on Windows

Windows breaks on:

- bare PATH tools called from a script,
- PowerShell written outside a `~~~powershell` fence,
- calls to `bash` (it is WSL, or absent),
- Go-fence scripts registered by `/c/` paths.

Before composing a `.bsh` tool for cross-OS use, read the Bash# tour chapters
`07-commands`, `04-islands` and `10-windows`, and the engine document
`docs/bashpp-polyglot-fences.md`. In any test that runs a registering doctor, sandbox
`HOME` and `BASHY_COMMANDS_DIR`.

## Tray and service lifecycle

- A desktop surface (the tray) only watches supervised units: it dials the admin port and
  reads `status --json`. It has no Start/Stop and never spawns `bashy app serve`.
- Reason: a tray that ran `outpost enable` in the user session started a duplicate daemon
  on Windows (port clash, lost pidfile). Lifecycle belongs to the supervisor and the admin
  view.
