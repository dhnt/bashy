---
id: 01a2933c-5673-7294-9dde-473d2bbded86
seq: 52
form: page
type: gotcha
title: 'Gate lane mechanics: remote jobs, containers, shipping a tree, and venue faults that look like bugs'
description: 'Concrete mechanics for running a job on the gate host: keeping a detached job alive, script hygiene over ssh, container permissions and networking, shipping source trees, and the list of venue faults that were mistaken for product bugs; WHEN a remote job dies or hangs, a container lane fails every row, podman exits 125 or 129, a gate behaves differently on a new venue, or you prepare a gate candidate tree.'
tags:
    - gate-lane
    - gate-host
    - podman
    - ssh
    - wsl
    - venue
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:34Z"
---

# Gate lane mechanics

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The pages `long-wsl-jobs-on-the-windows-test-host-over-outpost-ssh-keep-the`, `outpost-ssh-exec-caps-a-remote-command-at-1-minute-a-wsl-keepali`, `gate-lane-archive-copies-break-git-tracked-tree-tests` and `disable-appledouble-metadata-when-staging-go-source-from-macos` cover their own traps. This page collects the rest.

## The lane itself

- Lanes are headless: `script/gate-lane.sh`.
- `gate-lane run` gives `/tmp` a private view. Put build outputs and e2e HOMEs under the lane directory.
- One source tree per gate candidate, in a clean directory of worktrees at the pins. A second run once re-pinned a tree the first container had mounted. Shared checkouts hold other agents' dirty work, and the stage key includes dirty diffs.
- A lane runs the repositories' own recipes: the engine's `make test-full`, bashy `bashy dag test` with the candidate first on PATH, bashsharp `go test`. Use the Go version on the toolchain line and do not force `CGO_ENABLED`. Bespoke lanes produced venue reds.
- The coreutils locale oracle tests need `de_DE.ISO-8859-1` generated. They skip with a stated cause when it is absent.
- Never launch the same gate script twice.
- Give each run of the circle-chat-e2e gate a fresh evidence name. It refuses an existing evidence file.

## Build tooling in the image

- Tooling: `tools/bashy-build/{build.sh,run.sh,go.sh}`. The candidate lock is `BASHY_BUILD_LOCK`. Set `BASHY_BUILD_CPUS=8` for parallel suites.
- Gate from a real git clone with:

```bash
HOST_GO="bashy go" GO=tools/bashy-build/go.sh BASH53_BASE_IMAGE=<image> BASH53_OCI="bashy oci" BASHY_TEST_LANE=<distinct>
```

- Host-side gate helpers need `HOST_GO`.
- `tools/bashy-build/run.sh` joins its argv into one string run by `/bashy -c`. `-- sh -c '...'` loses its quoting, and a step can "pass" having run nothing. Use `run.sh . -- 'cmd && cmd'`, or a script file inside the work tree.
- `/bashy` inside the build image is the previous release, not the candidate. A gate step that must see candidate behaviour uses the binary the gate built: `gate-out/bashy-linux-<arch>`.
- A standard linux bashy is not static. The in-image one is the `-tags bashy_scratch` build.

## Container permissions and networking

- A container lane that runs as uid 10001 and mounts the clone at its host path fails every row with `bashy dag: adapter yoke/dag/dag.bsh not found` (exit 127) when the clone sits under a mode-700 directory. Keep gate clones under `/srv`.
- An evidence directory not writable by that uid fails with `open /evidence/...: permission denied`. Make it mode 1777.
- Before restarting a run, kill the previous setsid process group, then `podman stop` its last container.
- Prefetch modules with `--network host`, then run the job with `--network none`. A bridged network namespace could not reach the WSL DNS resolver.
- Keep `/usr/sbin` and `/sbin` in PATH. podman's CNI firewall plugin needs iptables; without it podman exits 125.
- Run the Bash gate apart from test runs. They race on a chown of the shared podman cache volume.

## The podman machine

- One podman machine per host. Take `bashy claim host:<name>` first.
- Never restart a podman machine that runs a live service, and never switch it to rootful. Use a separate small rootful gate machine. An 8 CPU, 8 GiB VM plus a full lane coincided with the host going unreachable.
- Cap gate containers below the machine's size. Other services share it.
- Inside the VM: pass scripts as base64 (`echo B64 | base64 -d | bash`) because nested quoting breaks; detach with `setsid nohup`; set `GOTMPDIR` to a directory on disk, because the VM's `/tmp` is a small tmpfs.

## Keeping a remote job alive

- One call is cut at about 10 minutes. A cold build plus a gate can exceed that. Warm the build cache with a first run, or keep each remote command under 10 minutes.
- A detached job on a WSL gate host dies when no session is attached, because WSL idles out. Plain `nohup` gave podman exit 129.
- Use `setsid nohup ... & disown`, have the script write a log and a DONE marker, and keep an attached polling or tail session. Or run the job in the foreground of one ssh session that you start in the background locally.
- A detached job dies if the ssh command returns at once. Keep the command alive a few seconds (`sleep 20`).
- An ssh session wrapped in `timeout` kills what it started. Detach with `systemd-run`.
- A `&` inside a foreground tool call dies with the call.
- When the ssh route does not return at command end: upload with `timeout 70 ssh HOST 'cat > file' < file`, start long jobs with a local `nohup ssh ... > out &`, and poll for the DONE marker.

## Script hygiene over ssh

- Always redirect `< /dev/null`. `script -qec` hangs `cmds/patch` on `/dev/tty` and swallows a piped heredoc.
- Put package lists inside the script. Quoting is lost over `ssh ... bash -s -- ARGS`.
- Generate scripts from the umbrella root, so relative `git -C repo` paths hold.
- Add `git config --global --add safe.directory PATH` per checkout.
- Never forward a large stage to a remote shell as base64 inside a heredoc. bash holds a heredoc in memory, with a 2 GB string limit: `bash: xrealloc: cannot allocate ... bytes`. Ship the command as a small script with `tee` (no `>` redirection through a Windows shell), then stream stdin raw.
- Never run `pkill -f <script>` from a remote `bash -c` whose own command line contains the script name. pkill kills the caller.
- Never run `find /` on a lane.

## Users and HOME on the gate host

- Jobs that run as root use root's HOME. Run unit suites AS the test user: `su TESTUSER -c '... setsid -w go test ...' < /dev/null`. Root jobs with the test user's HOME left tens of thousands of root-owned files there and caused "permission denied" reds.
- On the Linux lane, put `GOTMPDIR` outside the home directory, pin `GOROOT`, and set `GOTOOLCHAIN=local`. Otherwise paths print as `$HOME/...` and six bashy tests fail.
- The terminal-owning bash53suite tests and the "no shaping agent configured" tests fail as root there. That is venue.

## Shipping a tree to a remote venue

- `git archive` drops submodule contents, and `go.work` references the submodule directories. Use:

```bash
COPYFILE_DISABLE=1 git ls-files --recurse-submodules -z | tar --null -T - ...
```

  with no path rewrite, or clone on the host.
- macOS tar puts `._*` files into a source tarball. Use `COPYFILE_DISABLE=1` and `--no-mac-metadata`.
- Large sftp puts may never land. Send thin bundles.
- Stage test fixtures inside the Linux filesystem of the gate VM, never on an NTFS copy. NTFS makes every file 0777 and breaks the bash `errors` fixture.
- The e2e builds bashy from the umbrella checkout with `GOWORK=off`. If that bashy is stale or held by a weave run, pass `UMBRELLA=<dir with current bashy+outpost>` and check `identities.bashy-sha` in the evidence before reading results.

## Venue faults that looked like product bugs

Classify before any code change. Never patch shell code to pass a new venue.

- podman-init leaving TSTP, TTIN and TTOU blocked.
- A root-owned `/tmp`. No machine-id.
- An image account named "bashy" tripping a leak check.
- No vendor CLIs in the image.
- The build image's bashy-as-sh shadowing the system sh for `command -p`.
- Entrypoint and HOME inherited into the gate image.
- Load-only races that show only in full parallel suites.
- A WSL clock stepping back about 2 s every 30 s, because systemd-timesyncd fought the Hyper-V host time sync. Fresh JWTs were "not valid yet" and e2e failed spuriously. Disable timesyncd in the distro. The e2e harness reports backward steps as INVALID (venue).
- An exported DISPLAY with a crashed display server: desktop queries hang 15 to 45 s (Python `webbrowser` calling `xdg-settings`). Hide the display from candidate phases.
- Embedded k3s on 2 vCPU: k3s lost its leader lease and killed whole satellites. Such venues need 4 vCPU and one slice at a time; a neighbour slice's k3s start kills a satellite ("cache sync failed"). `bashy e2e-fleet run --name N` is serial by default.
- Test processes inherit the agent session's identity (`BASHY_INSTANCE`, vendor session variables). Approval tests that play "the person" are refused, and tests that parse output see a session banner. Clear it in the test (yoke `isolateApprovals`, bashy agentos `TestMain`). Prove a venue red with `env -i` on the base commit.
- Tests prefer `bin/bashy` if present. Rebuild it before `go test`.
- The smoke candidate must be on PATH as `bashy`.
- govulncheck needs yoke's ollama and podman sources hydrated.
