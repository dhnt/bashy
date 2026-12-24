// Offline acceptance examples for S945.6 and S945.7. No shell or model calls.
package catalog

import (
	"encoding/csv"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"reflect"
	"strings"
	"testing"
)

// Keep the published matrix as the source of the outlines.
func seed(t *testing.T) map[string]bool {
	t.Helper()
	raw, err := os.ReadFile("../dhnt-language-evolution.md")
	if err != nil {
		t.Fatal(err)
	}
	f, err := os.Open("roles.csv")
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	roles, err := csv.NewReader(f).ReadAll()
	if err != nil {
		t.Fatal(err)
	}
	families := map[string]bool{}
	for _, r := range roles[1:] {
		id := r[0]
		if len(r) != 4 || families[id] || r[1] == "" || r[2] == "" || r[3] == "" {
			t.Fatalf("invalid roles %v", r)
		}
		prefix := "| " + id + " " + r[1] + " |"
		if strings.Count(string(raw), prefix) != 1 {
			t.Fatalf("expected one matrix row for %s", id)
		}
		_, row, _ := strings.Cut(string(raw), prefix)
		line, _, _ := strings.Cut(row, "\n")
		cells := strings.Split(strings.TrimSuffix(line, "|"), "|")
		if len(cells) != 4 || !strings.Contains(cells[0], " / ") {
			t.Fatalf("%s needs capability, gap and N/Q/F cells", id)
		}
		for i, c := range cells[1:] {
			if strings.TrimSpace(c) == "" {
				t.Fatalf("empty outline %s%c", id, "NQF"[i])
			}
		}
		families[id] = true
	}
	for i := 1; i <= 30; i++ {
		if !families[fmt.Sprintf("%02d", i)] {
			t.Fatalf("missing seed %02d", i)
		}
	}
	return families
}

type record map[string]string
type example struct {
	Kind, Expect string
	Change       record
}
type event struct {
	Op, ID, Parent, Previous, Name, Author, Scope, Criterion, Reviewer, Target, Expect, Reason string
	Fields                                                                                     []string
	Cases                                                                                      []example
	Change                                                                                     record
}
type trace struct {
	Report record
	Events []event
}

func fixture(t *testing.T) trace {
	t.Helper()
	f, err := os.Open("evolution.json")
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	dec := json.NewDecoder(f)
	dec.DisallowUnknownFields()
	var v trace
	if err := dec.Decode(&v); err != nil {
		t.Fatal(err)
	}
	if dec.Decode(new(any)) != io.EOF {
		t.Fatal("unexpected trailing data")
	}
	return v
}

// Change describes differences between a target and a reference report.
// An explicitly empty value represents a missing identity.
func compare(report record, fields []string, change record) string {
	var ask, rerun []string
	for _, k := range fields {
		got, ok := change[k]
		if !ok {
			got = report[k]
		}
		if got == "" || report[k] == "" {
			ask = append(ask, k)
		} else if got != report[k] {
			rerun = append(rerun, k)
		}
	}
	if len(ask) > 0 {
		return "ask " + strings.Join(ask, ",")
	}
	if len(rerun) > 0 {
		return "rerun " + strings.Join(rerun, ",")
	}
	return "reused"
}

func (v trace) replay(parents map[string]bool) error {
	definitions := map[string]event{}
	status := map[string]string{}
	for n, e := range v.Events {
		d := definitions[e.ID]
		fail := func(msg string) error { return fmt.Errorf("event %d %s %s: %s", n+1, e.Op, e.ID, msg) }
		var got string
		switch e.Op {
		case "propose":
			if status[e.ID] != "" || parents[e.ID] {
				return fail("duplicate identifier")
			}
			if !parents[e.Parent] && status[e.Parent] != "active" {
				return fail("unknown parent")
			}
			if e.Previous != "" && (status[e.Previous] != "retired" || definitions[e.Previous].Scope != e.Scope) {
				return fail("invalid predecessor")
			}
			if e.Name == "" || e.Author == "" || e.Scope == "" || !strings.HasPrefix(e.ID, e.Scope+"/") || e.Criterion == "" || len(e.Fields) == 0 {
				return fail("incomplete proposal")
			}
			seen := map[string]bool{}
			for _, k := range e.Fields {
				if v.Report[k] == "" || seen[k] {
					return fail("unknown or duplicate field")
				}
				seen[k] = true
			}
			definitions[e.ID] = e
			status[e.ID] = "proposed"
			continue
		case "adopt":
			if status[e.ID] != "proposed" || e.Reviewer == "" || e.Reviewer == d.Author {
				return fail("independent review required")
			}
			for id, x := range definitions {
				if status[id] == "active" && x.Name == d.Name && x.Scope == d.Scope {
					return fail("local collision")
				}
			}
			if len(d.Cases) != 3 {
				return fail("need N,Q,F examples")
			}
			for i, ex := range d.Cases {
				answer := compare(v.Report, d.Fields, ex.Change)
				if ex.Kind != string("NQF"[i]) || answer != ex.Expect || !strings.HasPrefix(answer, []string{"reused", "ask ", "rerun "}[i]) {
					return fail("invalid example " + ex.Kind)
				}
			}
			status[e.ID] = "active"
			continue
		case "retire":
			if status[e.ID] != "active" || e.Reason == "" {
				return fail("invalid retirement")
			}
			status[e.ID] = "retired"
			continue
		case "translate":
			target := definitions[e.Target]
			if status[e.ID] != "active" || status[e.Target] != "active" {
				return fail("inactive dialect")
			}
			got = "clarify"
			if d.Criterion == target.Criterion && reflect.DeepEqual(d.Fields, target.Fields) {
				got = "compatible"
			}
		case "expand":
			if len(e.Fields) == 0 || e.ID != "" {
				return fail("expected explicit fields without alias")
			}
			for _, field := range e.Fields {
				if v.Report[field] == "" {
					return fail("unknown comparison field")
				}
			}
			got = compare(v.Report, e.Fields, e.Change)
		case "history", "use":
			if status[e.ID] == "" {
				return fail("unknown revision")
			}
			got = "blocked"
			if e.Op == "history" || status[e.ID] == "active" {
				got = compare(v.Report, d.Fields, e.Change)
			}
		default:
			return fail("unsupported operation")
		}
		if e.Expect != got {
			return fail("expected " + e.Expect + ", observed " + got)
		}
	}
	return nil
}

func TestCatalog(t *testing.T) {
	families := seed(t)
	v := fixture(t)
	if len(v.Events) < 18 {
		t.Fatal("missing extension")
	}
	if err := v.replay(families); err != nil {
		t.Fatal(err)
	}
	t.Logf("%d seed families, %d outlines, %d events", len(families), len(families)*3, len(v.Events))
}

func TestRejectInvalidHistory(t *testing.T) {
	parents := seed(t)
	tests := map[string]func([]event){
		"duplicate identifier":        func(es []event) { es[1] = es[0] },
		"unknown parent":              func(es []event) { es[0].Parent = "missing" },
		"independent review required": func(es []event) { es[1].Reviewer = es[0].Author },
		"invalid example F":           func(es []event) { es[0].Cases[2].Expect = "reused" },
		"observed blocked":            func(es []event) { es[7].Expect = "reused" },
		"observed clarify":            func(es []event) { es[5].Expect = "compatible" },
	}
	for want, mutate := range tests {
		t.Run(want, func(t *testing.T) {
			v := fixture(t)
			if len(v.Events) < 18 {
				t.Fatal("missing lifecycle events")
			}
			mutate(v.Events)
			if err := v.replay(parents); err == nil || !strings.Contains(err.Error(), want) {
				t.Fatalf("expected %q, got %v", want, err)
			}
		})
	}
}
