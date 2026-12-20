---
id: 01a2933c-5826-73e4-bd75-c408185d655f
seq: 55
form: page
type: runbook
title: 'bashy release and promotion: the route from frozen candidate to promoted tag, and its traps'
description: The ordered release route for a bashy release candidate (local gates, dist, receipt, one GitHub build, tier smoke, QA refs, promote), the freeze mechanics across repositories, and the failures seen on that route; WHEN you freeze, tag, dispatch `release.yml` or `promote.yml`, a GitHub release run fails or sits queued, a tier verdict fails, or the license gate blocks a release.
tags:
    - release
    - promotion
    - freeze
    - github-actions
    - tier-verdict
    - license-gate
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:35Z"
---

# bashy release and promotion

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

`CLAUDE.md` owns the rules that no release happens without the operator's approval and that hosted changes ship on the release train. This page is the mechanics.

## Principle: one GitHub build per release, and it cannot fail

- No builds, tests or retries on GitHub runners. GitHub only publishes.
- Before the single `release.yml` dispatch, run locally: `dag dist`, the local release gate receipt bound to manifest and commit, the offline preflight, and the changelog public-claim checks.
- A GitHub-side failure is root-caused before any retry. Never re-run a failed build blindly: read the failing log first.
- A tag pushed in parallel with the local gates once burned about seven release runs. Local gates go green on the frozen commit first.

## The route

1. Freeze the candidate. No freeze until `bashy mod drift` has no stale row and every umbrella gitlink is at its head.
2. Dist on the gate host: 5 platforms, 34 assets, 300 s target. Releases build with `bashy dag dist`, run by the immediately previous release in its locked builder image, not goreleaser (operator, 2026-11-17). One bashy link per target; bash and sh are argv[0] personalities. A 31-minute goreleaser stage was 18 full links on a cold runner.
3. Local release gate receipt: license plus govulncheck with 0 reachable. SBOM, license and vulnerability checks run once, in the local gate.
4. DOM shaping smoke.
5. Write the notes ref `refs/notes/bashy-local-gates`.
6. Create the draft release. Run the local preflight.
7. Push the tag `vX-dev` at the frozen commit.
8. Dispatch ONE `release.yml` run with `-f evidence_commit=<notes sha>`. `release.yml` is workflow_dispatch-only and needs the local dist draft plus `evidence_commit`. The build takes about 45 to 58 minutes and produces a pre-release.
9. Run native tier smoke on the QA hosts (tier 1, 2 and 3 per OS).
10. Commit the tier verdict `release/tier-verdicts/<c8>.json`. Its `umbrella` field must name a pushed commit.
11. Create the QA refs `refs/qa/<ver>/{linux,darwin,windows}`. Never fake QA refs.
12. Tag the umbrella `candidate/bashy-<version>`.
13. On the operator's typed go: push the bare tag `vX` (it triggers no build) and dispatch promote:

```bash
gh workflow run promote.yml -f version=vX -f tier_verdict=<raw URL of the verdict json>
```

14. Spot-check: `checksums.txt` equals the `-dev` release's, and the scratch image is byte-promoted.

Binaries embed the source sha. Any new commit means a dist and receipt rerun and a re-targeted draft. Every source commit costs about a 20-minute candidate re-roll, so batch tooling commits apart from Go changes.

## After promotion

- The promoted release has 6 fewer assets than `-dev` by design: the `-dev` Linux packages are not promoted.
- If registration fails after promotion, retry with:

```bash
gh workflow run promote.yml --ref main -f version=vX -f register_only=true
```

- `releaseeligibility --signed-assets` checks the Sigstore pins of third-party tools, not OS code-signing.

## Real-world checks BEFORE `release-dist`

One release looped through five candidates because each build, publish and QA cycle of 3 hours or more found one layer of the same defect.

- Run the real-world candidate checks on gate cross-built binaries before `release-dist`:
  - replace both bashy and outpost on the Windows QA host with outpost running;
  - run one real-image lane on the gate host.
- QA must mirror the real installer: outpost plus bashy, the default directory, the service. A QA script once upgraded only bashy, while outpost auto-rolls bashy to its own version.
- Unit tests with fakes hid the defect: a fake runner hid an ENTRYPOINT bug.
- Exercise a new publish path on a throwaway draft before the real candidate. `release.yml` preflight with `contents: read` could not see draft releases ("release not found"), and no local preflight reproduces GitHub-side token scope. The fix was `contents: write` (bashy 6c36c0a7).

## Tier verdict

- A FAIL classifies each lane as PRODUCT or VENUE.
- A product fail blocks promotion. The `-dev` pre-release notes carry the known issue and its workaround, and promotion moves to the next candidate.
- The native tier-smoke kit (`docs/tier-smoke.dag.md`, `script/tier-smoke-lib.sh`) lives in the private hosted repository and runs with `PUBLIC_ROOT` pointing at an umbrella worktree. Copy it into scratch. Never commit it to a public repository.

## Freeze mechanics across repositories

- Each repository gets a `baseline/freeze` branch. Consumers pin the branch commits. Mains fast-forward only after the gates.
- During a train, only docs-only umbrella commits and unmerged worker branches are fine. Pins belong to the release conductor.
- Other sprints hold READY branches, rebase at the freeze-end announcement, land fast-forward only in dependency order, and report each head.
- Keep release-tag commits on main's lineage. A tag on an unmerged release-branch commit left installs unable to move their source checkout.
- During a freeze, treat any `bashy/examples/` change as a product change: regenerate adapterembed and rerun the affected legs. Only commits that touch `kb/defaults` alone skip reruns, because `kb/defaults` is outside the binary and is fetched from the release source pin.

## The license gate

- bashy's release license gate is fail-closed: `bashy release sbom`, `scripts/verify-license-gate.sh`, `go list -deps`. It reads every transitive module's LICENSE. An exception needs a reviewed license file.
- A dependency with no license file blocks every release. A File Browser fork once pulled two modules with no license file and blocked a candidate.
- Clear it at the source, not with an override. The fork replaced upstream `go-cache` and `go-logger` with `backend/internal/cache` and `backend/internal/logger`, a thin `log/slog` facade; the host owns the handler.
- No logging framework in forks. bashy uses standard OTel.
- The local release-gate receipt accepts an older vulnerability database when it matches upstream. It records `database_upstream_modified`. A 7-day freshness rule used to refuse when upstream had not changed.

## GitHub-side traps

- Release workflow fetch steps need `GITHUB_TOKEN: ${{ github.token }}`. The asset-API fallback hits 403 rate limits on macOS runners. The release download URL can serve a persistent 504 for one asset while the API serves it.
- A release run that sits `queued` with no jobs never started. Re-push the same tag.
- Push a release tag with the system git when the tagging script runs under bashy (its git is the pure-Go one).
- When disk fills during a release, trim go-build cache entries older than 6 hours.

## Hosted plane

- A hosted-plane story is done when it is merged to dev, verified on the gate host, and recorded "merged, verified, NOT live" (operator, 2026-11-23). Each release costs 1 to 2 hours of gate and person time plus hosted billing.
- Hosted tests run on the gate host against a standalone instance of the dev commit.
