---
id: 01a2933c-64c4-7468-af98-b06425a0cb8f
seq: 78
form: page
type: gotcha
title: 'outpost ssh, scp and elevation, field notes: routes, lost output, stdin, quoting, file transfer'
description: 'Collects the traps of running remote commands and moving files through outpost: relayed versus direct routes, the 10-minute cut, missing stdin, flattened quoting on Windows hosts, hourly elevation expiry, where scp puts files and the relay size cap. WHEN `outpost ssh` returns nothing, is cut mid-run, fails with "client elevation expired", "invalid elevation cookie" or "invalid host password", or `outpost scp` loses a file or dies with "connection lost" (keywords: outpost ssh exec, outpost connect --stdin, keep-alive, port 2222, authorize, EncodedCommand, bash -s, scp, mesh-direct)'
tags:
    - outpost
    - ssh
    - scp
    - elevation
    - windows
    - remote
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# outpost ssh, scp and elevation: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped page `windows-remote-ops-over-outpost-ssh` is the runbook for Windows hosts.
This page adds the traps recorded since, for every host type.

## Pick the route

- `outpost ssh exec ALIAS -- CMD` is relayed through the satellite. It uses cloud
  bandwidth, does not forward stdin, is cut at about 10 minutes, delivers output only at
  exit, caps stdout near 1 MiB and often drops the output of a quiet command.
- Prefer the direct form `outpost ssh USER@HOST -- ...` (mesh or LAN, about 3 to 4 s per
  call), or plain LAN ssh to the outpost sshd on port 2222.
- Same-LAN `outpost ssh` goes peer-direct (route=mesh-direct) once the daemon runs outpost
  af7f4b2 or later. Same-room traffic through the relay wastes money and time.
- Batch remote probes into one call: pipe one script to `bash -s`.
- For long work, write to a log on the remote host and read it with a second short
  command. Use `grep -a` if the log has binary bytes.

## Elevation

- Elevate without typing: `outpost connect --stdin HOST` reads the password on stdin.
  From the vault:
  `bashy secret exec SECRET=PW -- sh -c 'printf %s "$PW" | outpost connect --stdin HOST'`
- Elevation lapses after about 1 hour (`client elevation expired`). For a multi-hour run
  keep `outpost connect --stdin --keep-alive HOST` running in the background, or re-elevate
  before the long step.
- `outpost ssh <host>` failing with "invalid elevation cookie ... expired" or "no TTY for
  password prompt" is fixed by caching the cookie as above. `$OUTPOST_SSH_PASSWORD` alone
  does not satisfy the tunnel's re-elevation.
- Without `--user` when the OS user differs, `outpost connect` fails with "invalid host
  password". Each failure counts toward a 15-minute lockout.

## The LAN ssh listener (port 2222)

- To give an outpost host a LAN ssh listener: run `outpost builtins set --service sshd=on`
  on the host, then `outpost ssh authorize add "<pubkey>"` for the client key
  (`list` and `rm` likewise).
- Port 2222 is outpost's own ssh server, not the OS one. Keys in `authorized_keys` are
  ignored.
- On Windows add an inbound firewall rule for TCP 2222 on all profiles. The stock outpost
  firewall rules were Public-profile only while the adapter was Private.
- Standard `scp` and SFTP against port 2222 authenticate but stall at 0 bytes. It does not
  forward stdin on exec.
- Before declaring a host down, check `bashy outpost peers status` and plain ssh on 2222.
  The outpost sshd can become tunnel-only, and Windows drops ICMP, so ping proves nothing.

## The remote shell is bashy and joins argv unquoted

- The remote shell behind `outpost ssh` is bashy. It joins argv without quoting and, on a
  Windows host, eats `$`.
- `outpost ssh HOST -- bash -c "..."` through a Windows hop mangles quotes, and a `|` in an
  argument breaks. Send the script on stdin with arguments baked into it:
  `outpost ssh HOST -- wsl -u root bash -s < script.sh` (or `bash -s <<EOF`).
- On a Unix host, pipe scripts as `bash -lc 'echo B64 | base64 -d | bash'`. The
  double-quoted form returned nothing. `exec 2>&1` at the top of a piped script swallowed
  its output.
- On a Windows host `outpost ssh HOST -- bash -s` launches WSL as root. The native shell is
  `<profile>/AppData/Local/outpost/bashy.exe -s`.

## PowerShell on a Windows host

- Short commands: `outpost ssh exec HOST -- "powershell -NoProfile -EncodedCommand <base64 UTF-16LE>"`.
- Long scripts: send the script on stdin (`powershell -NoProfile -Command -`). Windows
  argv is length-limited, so avoid long `-Command` or `-EncodedCommand` values.
- `$env:LOCALAPPDATA` and statements that error made the whole output vanish. Keep probes
  simple and check one thing per call.
- Write PowerShell logs to a temp directory and fetch them with `outpost scp`. The ssh
  session often never closes.

## stdin and binary data

- `outpost ssh exec` does not pass stdin through. `cat FILE | outpost ssh exec ...` prints
  nothing.
- The Windows ssh pipe is not binary-safe. Send small binaries as gzip plus base64. Move
  larger files with `outpost scp`.

## outpost scp

- `outpost scp` is local to remote or remote to local only. Host-to-host copies are not
  supported.
- A file sent to a Windows host with a relative destination lands in the outpost service's
  working directory: `C:\Windows\System32` under the service (seen as
  `/mnt/c/Windows/System32` from WSL), or `%LOCALAPPDATA%\outpost`. It is not the home
  directory, and the file may take a moment to appear.
- Give an absolute Windows destination path when sending to a Windows host. If a file
  landed in the working directory, move it from there and delete the stray copy.
- When pulling to a Windows client, a remote source with a drive colon is accepted but the
  local destination must be relative. An absolute `C:\` destination triggers
  "host-to-host copies are not supported". Use
  `Set-Location <dir>; outpost scp HOST:C:/path/file name` or
  `outpost scp -r HOST:C:/dir .`.
- Mesh scp ran at 1 to 2 MB/s.
- The hub relay caps a transfer at about 10 MB. `outpost scp` of a large binary dies with a
  bare "connection lost" (todo be2c257a). Use a direct (LAN) path or build on the target.

## Mesh

- Mesh name lookup across different hub pairings fails. `outpost mesh listen <peer-id> git`
  works.

## Short recipe for a long remote run

1. Elevate with `--keep-alive` from a vault secret.
2. Copy the script with `outpost scp` to an absolute path.
3. Start it so it writes a log and a final `rc=` line.
4. Poll the log with short direct `outpost ssh USER@HOST -- ...` calls.
5. Fetch the log with `outpost scp` when it ends.
