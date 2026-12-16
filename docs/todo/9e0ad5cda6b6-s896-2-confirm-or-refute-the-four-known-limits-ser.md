---
id: 9e0ad5cda6b6
kind: spike
title: 'S896.2: confirm or refute the four known limits (serving host only Codex on macOS, setup by hand, who approves, choosing by operating system) and file each real gap with evidence; build nothing'
seq: 4558
status: done
priority: p1
labels:
    - remote-worker
reporter: owner
created: 2026-12-15T20:12:40.622905Z
assignee: pool-4xpacbg6aspi5pho
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
closed: 2026-12-16T06:36:26.093535Z
closed_by: claude-fable5.2
---

Spec: docs/plan-remote-agent-worker.md, story S2. Existing design: docs/design-fleet-dispatch.md, section 'Sprint 872: leases across outposts in a circle'. Existing test: TestGatewayAgentRendezvousCircle.

Observed 2026-12-15 (assistant seat, read-only probe of the owner's Windows host through the outpost shell): a fifth limit, before any of the four. No agent tool is installed there. In the native shell, bashy resolves none of codex, claude, agy, muse or opencode (commands show: not-found), though bashy agent list shows the bindings; gh is present and not signed in. Inside its Linux subsystem bashy, go and git are present; none of the five agent tools and no gh. So a worker cannot start on that host today whatever the lease machinery allows. Needed, in order: install the tools (an agent can, no credential involved), then the owner signs each vendor tool in once (a credential, the owner's step), then the serving-host limit is checked for Windows and Linux. Ask the owner for the fewest sign-ins that unblock the first real run: one worker tool and gh.

S896.2 source findings at yoke a0bc7f20

1. Serving limits confirmed. The production backend checks Codex and Darwin twice, during offer filtering and launch. See bf08dc838669 for OS and 78e1a04ed2be for tool support. TestGatewayAgentRendezvousCircle supplies a fake backend, so its fixture result cannot establish native platform support.
2. Separate setup confirmed in 08b6dee61ccc. The existing account pairing is required by pkg/weave/circle_wire.go:141–144 but cannot supply the private link entries or dedicated serving credentials. Distinct outposts using the same profile are rejected before transport (ca1b694ea041). This comparison does not determine whether two profiles share one owner.
3. Approval requires a serving rule plus a decision on the specific request (pkg/weave/circle_host.go:30–47,117–139 and pkg/ask/circle.go:7–20). A local agent decision without channel or actor attribution requires a covering delegation. The ordinary local approval command uses this path (pkg/ask/approval.go:451–461,755–765). The remote gateway decision policy requires the GatewayOwner flag and original task in addition to the token and approver checks (pkg/ask/remote.go:129–147).
4. Placement limit confirmed in aaee4512bf4e. Circle, band and vendor preference are available. The selector has no OS or machine size filter. Neither is a top-level offer field.
5. The existing Windows observation is tracked separately in a8c82ca3edc4. No live host was queried. Tool availability, authentication and serving eligibility are separate checks.

Only S2 was examined. S1 and S3 remain untouched.

## Offline evidence, 2026-12-15

One approved Darwin arm64 pass with Go 1.27.4 at yoke a0bc7f20. All 13 top-level tests and 9 subtests passed across four packages with zero skips. Passing refusal tests reproduce the limitations. The tests used a private temporary home, synthetic data and an off-tree overlay. No vendor worker, remote host, service or sandbox ran.

- TestS896Binding checked local policy only. Darwin accepted the Codex fixture with both synthetic credentials and refused four other tool names. Linux and Windows refusal follows from source. Neither platform ran here.
- TestS896Links accepted distinct profiles and refused a missing file, a public file, a short key and an identical profile on distinct hosts.
- TestS896Placement listed command flags and request and offer fields. The source selection loop confirms how those fields are used.
- TestS896LeaseScope and TestS896Approval reproduced 39eb88854b52. With the host sprint empty, the named agent needed approval delegation without a sprint restriction. The local decision check did not grant authority on the basis of an agent name. The test used a named agent and did not seat a real steward. TestS896Remote checked the decision policy using synthetic owner and task assertions. Actual chat delivery remains untested.

Independent read-only Claude Fable 5.2 review passed. The test covers the gateway policy inputs, leaving upstream identity verification and chat delivery untested. Other decision channels were outside the probe.

### Reproduction

The three Go blocks below are test inputs only. Save each under the indicated name in a private temporary directory D outside the physical yoke checkout. In that checkout, map each pkg/PACKAGE/s896_probe_test.go to D/PACKAGE_test.go in the Replace object of D/overlay.json, using absolute paths for both sides. Use an offline prewarmed workspace with an empty temporary HOME and TMPDIR, synthetic USER and LOGNAME, no inherited account settings, and explicit local Go caches. The test selector includes the Darwin-only binding refusal test.

```text
GOMAXPROCS=2 GOPROXY=off GOSUMDB=off GOENV=off GOTOOLCHAIN=local go test -overlay="$D/overlay.json" -v -p=2 -count=1 ./pkg/resources ./pkg/weave ./pkg/ask ./pkg/agentpool -run '^Test(CircleRejectsUnknownBinding|CircleDirective|CircleLeaseRule|CircleSpare|CircleQuotaFloor|DecideAgentNeedsADelegationAndIsRecordedAsItself|GatewayDigestBindsArgvHostAndTask|S896.*)$'
```

#### resources_test.go

```go
package resources

import (
	"runtime"
	"strings"
	"testing"
)

func TestS896Binding(t *testing.T) {
	const repo = "https://example.invalid/repo"
	const api = "BASHY_CIRCLE_OPENAI_KEY"
	const git = "BASHY_CIRCLE_GIT_TOKEN"
	for _, tool := range []string{"codex", "claude", "muse", "agy", "opencode"} {
		t.Run(tool, func(t *testing.T) {
			t.Setenv(api, "fixture")
			t.Setenv(git, "fixture")
			err := (poolBackend{}).CheckCircleBinding(tool, repo)
			t.Log(runtime.GOOS, tool, err)
			if tool != "codex" || runtime.GOOS != "darwin" {
				if err == nil || !strings.Contains(err.Error(), "binding or platform") {
					t.Fatal(err)
				}
				return
			}
			if err != nil {
				t.Fatal(err)
			}
			for _, k := range []string{api, git} {
				t.Setenv(k, "")
				err := (poolBackend{}).CheckCircleBinding(tool, repo)
				t.Log("missing", k, err)
				if err == nil || !strings.Contains(err.Error(), "dedicated") {
					t.Fatal(err)
				}
				t.Setenv(k, "fixture")
			}
		})
	}
}
```

#### weave_test.go

```go
package weave

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"github.com/qiangli/yoke/pkg/agentpool"
	"github.com/qiangli/yoke/pkg/ask"
	"github.com/spf13/pflag"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
)

func TestS896Links(t *testing.T) {
	d := t.TempDir()
	p := filepath.Join(d, "circles.json")
	if _, err := circleLinks(d); !os.IsNotExist(err) {
		t.Fatal(err)
	}
	good := circleLink{Self: "first", Peer: "second", Host: "one", PeerHost: "two", Circle: "team", Secret: base64.StdEncoding.EncodeToString(make([]byte, 32))}
	for _, name := range []string{"distinct", "same-profile", "short-key", "public"} {
		t.Run(name, func(t *testing.T) {
			l := good
			mode := os.FileMode(0600)
			switch name {
			case "same-profile":
				l.Peer = l.Self
			case "short-key":
				l.Secret = "AA=="
			case "public":
				mode = 0644
			}
			raw, err := json.Marshal([]circleLink{l})
			if err != nil {
				t.Fatal(err)
			}
			if err = os.WriteFile(p, raw, 0600); err != nil {
				t.Fatal(err)
			}
			if err = os.Chmod(p, mode); err != nil {
				t.Fatal(err)
			}
			_, err = circleLinks(d)
			t.Log(name, err)
			if (err == nil) != (name == "distinct") {
				t.Fatal("unexpected pairing outcome")
			}
		})
	}
}
func TestS896Placement(t *testing.T) {
	var flags []string
	newWeaveStoryHandoffCmd().Flags().VisitAll(func(f *pflag.Flag) { flags = append(flags, f.Name) })
	t.Log("handoff flags", flags)
	for _, v := range []any{circleMessage{}, agentpool.Offer{}} {
		typ := reflect.TypeOf(v)
		var fields []string
		for i := 0; i < typ.NumField(); i++ {
			fields = append(fields, typ.Field(i).Name)
		}
		t.Log(typ, fields)
		flags = append(flags, fields...)
	}
	for _, s := range flags {
		switch strings.ToLower(s) {
		case "os", "goos", "platform", "cpu", "memory", "disk", "size", "arch", "operatingsystem":
			t.Error(s)
		}
	}
}

func TestS896LeaseScope(t *testing.T) {
	for _, ambient := range []string{"", "123"} {
		t.Setenv(ask.DirEnv, t.TempDir())
		t.Setenv("BASHY_ROOM_DIR", t.TempDir())
		t.Setenv("BASHY_HOME", t.TempDir())
		t.Setenv("BASHY_SPRINT", ambient)
		ctx, cancel := context.WithCancel(t.Context())
		cancel()
		err := circleApproval(ctx, circleLink{Self: "host", Peer: "member", Circle: "team"}, circleMessage{ID: "fixture", Story: "fixture", Brief: "fixture", Sprint: 896})
		if err == nil || err.Error() != "owner approval unanswered" {
			t.Fatal(err)
		}
		reqs, err := ask.ListApprovals()
		if err != nil || len(reqs) != 1 {
			t.Fatalf("requests=%d err=%v", len(reqs), err)
		}
		a := reqs[0].Approval
		t.Logf("lease sprint %s, host environment %q, recorded sprint %q", a.Argv[8], ambient, a.Sprint)
		if a.Argv[8] != "896" || a.Sprint != ambient || a.Source != ask.SourceGatewayMember {
			t.Fatal("unexpected approval metadata")
		}
		if d, ok := ask.LoadDecision(reqs[0].ID); !ok || d.Allowed() {
			t.Fatal("unanswered lease not denied")
		}
	}
}
```

#### ask_test.go

```go
package ask

import (
	"strings"
	"testing"
)

func TestS896Approval(t *testing.T) {
	isolateApprovals(t)
	asHuman(t)
	t.Setenv("BASHY_SPRINT", "")
	argv := []string{"pool-lease", "peer", "fixture", "team", "fixture", "worker", "codex", "fixture", "896", "story", "{}", "brief"}
	req, err := Raise(ApprovalSpec{Source: SourceGatewayMember, Argv: argv, Effects: []string{"exec", "spend"}, Session: "fixture", Token: GatewayDigest(argv, "host", "fixture")})
	if err != nil {
		t.Fatal(err)
	}
	t.Logf("requested sprint 896, recorded sprint %q", req.Approval.Sprint)
	for _, tc := range []struct {
		name         string
		scoped       []string
		grant, allow bool
	}{
		{"seat-only", nil, false, false}, {"sprint-scoped", []string{"896"}, true, false}, {"approval-delegate", nil, true, true},
	} {
		t.Setenv("BASHY_AGENT", "")
		if tc.grant {
			if _, err := SetDelegation(Delegation{To: "fixture-steward", Kinds: []string{NeedApproval}, Sprints: tc.scoped}); err != nil {
				t.Fatal(err)
			}
		}
		t.Setenv("BASHY_AGENT", "fixture-steward")
		_, err := Decide(req.ID, Decision{Verdict: VerdictAllow}, DecideOpts{Token: req.Approval.Token})
		t.Log(tc.name, "accepted", err == nil)
		if (err == nil) != tc.allow || err != nil && !strings.Contains(err.Error(), "no delegation") {
			t.Fatalf("%s: %v", tc.name, err)
		}
	}
	if d, ok := LoadDecision(req.ID); !ok || d.Via != ViaDelegate || d.By != "fixture-steward" {
		t.Fatal("missing delegate attribution")
	}
}

func TestS896Remote(t *testing.T) {
	isolateApprovals(t)
	argv := []string{"pool-lease", "fixture"}
	req, err := Raise(ApprovalSpec{Source: SourceGatewayMember, Argv: argv, Session: "fixture", Token: GatewayDigest(argv, "host", "fixture")})
	if err != nil {
		t.Fatal(err)
	}
	for _, tc := range []struct {
		name, task   string
		owner, allow bool
	}{
		{"non-owner", "fixture", false, false}, {"other-task", "other", true, false}, {"owner-task", "fixture", true, true},
	} {
		d := RemoteDirective{ID: tc.name, Approval: req.ID, Host: "host", Token: req.Approval.Token, Verdict: VerdictAllow, By: "person:owner@fixture"}
		rc, err := ApplyRemote(d, RemotePolicy{Approvers: []string{d.By}, GatewayOwner: tc.owner, GatewayTask: tc.task})
		t.Log(tc.name, rc.Applied())
		if rc.Applied() != tc.allow || (err == nil) != tc.allow || err != nil && !strings.Contains(err.Error(), "original task") {
			t.Fatalf("%s: %v", tc.name, err)
		}
	}
}
```

### Captured output

```text
=== RUN   TestCircleRejectsUnknownBinding
--- PASS: TestCircleRejectsUnknownBinding (0.00s)
=== RUN   TestS896Binding
=== RUN   TestS896Binding/codex
    s896_probe_test.go:18: darwin codex <nil>
    s896_probe_test.go:31: missing BASHY_CIRCLE_OPENAI_KEY circle worker requires dedicated API and repository credentials
    s896_probe_test.go:31: missing BASHY_CIRCLE_GIT_TOKEN circle worker requires dedicated API and repository credentials
=== RUN   TestS896Binding/claude
    s896_probe_test.go:18: darwin claude no restricted circle launch for this binding or platform
=== RUN   TestS896Binding/muse
    s896_probe_test.go:18: darwin muse no restricted circle launch for this binding or platform
=== RUN   TestS896Binding/agy
    s896_probe_test.go:18: darwin agy no restricted circle launch for this binding or platform
=== RUN   TestS896Binding/opencode
    s896_probe_test.go:18: darwin opencode no restricted circle launch for this binding or platform
--- PASS: TestS896Binding (0.00s)
    --- PASS: TestS896Binding/codex (0.00s)
    --- PASS: TestS896Binding/claude (0.00s)
    --- PASS: TestS896Binding/muse (0.00s)
    --- PASS: TestS896Binding/agy (0.00s)
    --- PASS: TestS896Binding/opencode (0.00s)
PASS
ok  	github.com/qiangli/yoke/pkg/resources	0.902s
=== RUN   TestCircleDirective
--- PASS: TestCircleDirective (0.00s)
=== RUN   TestS896Links
=== RUN   TestS896Links/distinct
    s896_probe_test.go:47: distinct <nil>
=== RUN   TestS896Links/same-profile
    s896_probe_test.go:47: same-profile invalid pool link or reused key
=== RUN   TestS896Links/short-key
    s896_probe_test.go:47: short-key circle requires a private 32-byte pairing key
=== RUN   TestS896Links/public
    s896_probe_test.go:47: public pool circles.json must be private (0600)
--- PASS: TestS896Links (0.00s)
    --- PASS: TestS896Links/distinct (0.00s)
    --- PASS: TestS896Links/same-profile (0.00s)
    --- PASS: TestS896Links/short-key (0.00s)
    --- PASS: TestS896Links/public (0.00s)
=== RUN   TestS896Placement
    s896_probe_test.go:57: handoff flags [circle json message plain quiet reviewer to todo vendor yolo]
    s896_probe_test.go:64: weave.circleMessage [ID Op Reply Error Vendor Band Until Sprint Story Brief Lease Seat Branch Offer Offers Record]
    s896_probe_test.go:64: agentpool.Offer [Binding Tool Model Band Headroom ResetAt Terms]
--- PASS: TestS896Placement (0.00s)
=== RUN   TestS896LeaseScope
    s896_probe_test.go:92: lease sprint 896, host environment "", recorded sprint ""
    s896_probe_test.go:92: lease sprint 896, host environment "123", recorded sprint "123"
--- PASS: TestS896LeaseScope (0.03s)
PASS
ok  	github.com/qiangli/yoke/pkg/weave	0.969s
=== RUN   TestDecideAgentNeedsADelegationAndIsRecordedAsItself
--- PASS: TestDecideAgentNeedsADelegationAndIsRecordedAsItself (0.04s)
=== RUN   TestCircleLeaseRule
--- PASS: TestCircleLeaseRule (0.00s)
=== RUN   TestGatewayDigestBindsArgvHostAndTask
--- PASS: TestGatewayDigestBindsArgvHostAndTask (0.00s)
=== RUN   TestS896Approval
    s896_probe_test.go:17: requested sprint 896, recorded sprint ""
    s896_probe_test.go:33: seat-only accepted false
    s896_probe_test.go:33: sprint-scoped accepted false
    s896_probe_test.go:33: approval-delegate accepted true
--- PASS: TestS896Approval (0.02s)
=== RUN   TestS896Remote
    s896_probe_test.go:58: non-owner false
    s896_probe_test.go:58: other-task false
    s896_probe_test.go:58: owner-task true
--- PASS: TestS896Remote (0.02s)
PASS
ok  	github.com/qiangli/yoke/pkg/ask	1.394s
=== RUN   TestCircleSpare
--- PASS: TestCircleSpare (0.00s)
=== RUN   TestCircleQuotaFloor
--- PASS: TestCircleQuotaFloor (0.00s)
PASS
ok  	github.com/qiangli/yoke/pkg/agentpool	1.051s
```
