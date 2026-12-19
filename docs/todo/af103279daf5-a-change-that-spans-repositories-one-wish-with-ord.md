---
id: af103279daf5
kind: feature
title: 'A change that spans repositories: one wish with ordered parts, one undo'
seq: 4862
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:15.781725Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). The code is in yoke and the surface's contract is in bashy, which cites a yoke test through its pinned module. The lane takes one repository per wish, and a proposal merged to yoke's local branch has no published version for bashy to pin. Wanted: a design for a change that spans repositories. Needs its own review and plan first; not a quick fix.

Analysis, 2026-12-18 (owner discussion).

What the spec says. docs/shapeware-spec-v0.md section 4.3c, "A candidate that arrives as dependency pin lines", describes this case with bashy and yoke as its example. It is proposed, owner decision pending (Sprint 742 M6), and not implemented. Its model: each repository grades its own candidate; in the consuming repository the candidate is the pin lines (go.mod, go.sum, a source pin) and its surface grades only that the pins moved and that its contract passes at the new pins; the dependency commit must be resolvable first.

The unit: one wish, several parts. The owner's requirement is one-click undo and redo, which needs the change managed as one atomic wish. So the wish is the unit a person sees, approves, undoes and redoes, and it holds an ordered list of parts, one candidate per repository. Each part is still graded where it lives, by that repository's own gate and judge; a part is not a wish of its own with its own approval. The order comes from go.mod (bashy mod drift already reads that graph), producer first.

Order for a story whose contract is in the consumer: (1) the contract change is drafted in the consumer as the spec, and does not pass yet; (2) the code part is made and passes its gate in the producer; (3) that commit becomes resolvable; (4) the consumer part, the contract change plus the pin lines, passes its judge; (5) the wish is approved once, and the parts merge in order.

Undo and redo. The consumer's pin is the point of activation: the producer's commit changes nothing for anyone until a consumer pins it. Undo of the wish moves the pins back in reverse order, consumers first, then takes the producer's part off its local branch; redo replays forward. This needs the wish to record its parts and their before and after revisions, which nothing records today. Also found: a source proposal has no undo after approval at all. 'shape undo src/REPO' only closes an open proposal, and 'src revert REPO' resets the whole local branch to pristine.

Step 3, measured 2026-12-18. bashy's local Go module proxy can serve a commit that is on no remote. In a scratch folder: 'bashy mod proxy publish DIR --dir PROXY' on the lane's approved yoke commit (effdaa1c, on no remote) wrote github.com/qiangli/yoke v0.0.0-20261219001636-effdaa1c0be0. A scratch consumer with GOPROXY=file://PROXY first resolved it only with GONOSUMDB=github.com/qiangli/yoke set for that build; with the checksum database on it was refused (sum.golang.org: unknown revision). The downloaded copy held the new test. Notes: the same commit pushed unchanged later has the same pseudo-version and the same content, so a pin made this way stays valid; a squash or rebase upstream changes the commit and the pin must be redone; the refused lookup sends the module path and the version name to the public checksum server; yoke has eleven modules in one repository and each is published separately.

Recommendations on the spec's four open questions (the owner decides): one pin part per consuming repository, naming the dependency commit, all of that repository's modules moving together; go.sum may gain the lines the new pin requires, derived and not hand-written; an unreviewed dependency diff blocks the consumer's part; a source pin is declared as a file and a pattern in the surface's metadata.

The two views (owner, 2026-12-18). A person sees one change to the app. An agent sees several changes across the repositories underneath. Both are the same record: the wish is what a person is shown and acts on (approve, undo, redo, status, in plain words); the parts are what an agent works with (one candidate, gate and judge per repository). A person is never asked to approve, order or undo a part, and the status of the wish is the status of its least advanced part. This is one record drawn for two facets, as the facets and surfaces plan already has it.

The contractor model (owner, 2026-12-18). One contractor, one sprint: stories for several contractors are split into several sprints; the owner agent supervises and the contractor agent manages its sprint. Work on the owner machines merges on the main line with no pull request or branch; a contractor delivery crosses to the owner once per sprint. Open here: the form of that crossing. A shaping proposal (isolated, with a recorded test and a named author) is what a supervisor needs to judge, and would keep one lane for every change; it depends on the parts and the undo above. The rule is written in bashy/shapeware/paid-work/CONTRACT.md as not yet asserted, with the two product gaps it found.
