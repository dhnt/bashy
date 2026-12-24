# Replay a change to the interaction catalog

Run from the umbrella root.

```sh
bashy go test -count=1 -v docs/s945-catalog/catalog_test.go
```

The test joins [participant roles](roles.csv) to the [published matrix](../dhnt-language-evolution.md)
by family ID and name. It checks the presence of a capability, gap and three
outlines for every seed family. These 90 outlines describe expected behavior.
This check covers their structure. The experiment harness scores concrete
pilot tasks separately.

[The trace](evolution.json) opens a new family under 27 (verification).
The fixture represents a read-only question about a synthetic report.
A target inherits that report's values except those in `change`. An empty
value means missing. Ask for missing identities first, then require a fresh
run on any mismatch. Only a complete match can cite the prior run as reused.
No outcome grants approval, performs work or labels a run fresh.

To try a new category with this same comparison, append a proposal and
adoption to the trace. Give it an unused scoped ID, criterion, field list
and three checked examples in N/Q/F order. Use a different reviewer identity
and add a `use` event with an expected answer. This extends the data without a
new command. Other kinds of effects would need their own checks.

The sample demonstrates why a short name alone is unsafe. Two societies call
different procedures CAN-REUSE. The receiver asks for clarification. When
compiler identity becomes material, the team retires the original revision.
Two successors point back to it via `previous`, one for compiled evidence and
one for documentation. A historical replay still uses the original fields.
The final withdrawal blocks new shorthand and falls back to comparison with
an explicit list of fields.

The expected replay covers 30 families, 90 outlines and 18 events. Six
negative tests mutate the trace to check rejection of duplicate IDs,
unknown parents, self-review, a false reuse verdict, use after retirement
and incompatible translation. Identity labels and decisions are synthetic.
The test does not authenticate reviewers or measure agent learning.
