# Sprint 973 release plan

Prepare Bashy v1.0.0-rc.60 and Outpost v0.14.38 together. This plan authorizes preparation only. Wait for the supervisor's freeze signal. Confirm the previous tags and resolve each final commit before building.

## Before the freeze

1. Finish the example and scenario checks, the storefront work and all release blockers. Record the test census by repository and revision. Fix old and new failures, including intermittent failures, before freezing. Keep the original logs and repeat each failure by name.
2. Restore each branch backup and compare its changes with main before removing the branch. Preserve active work and any checkout with local changes or unverified commits.
3. Align module pins in dependency order. Check the linked source revisions, the umbrella gitlinks and `bashy mod drift`. Verify every change is on the intended release lineage. Record any remaining difference before proceeding.

## On the freeze signal

Record frozen heads. Hold unrelated changes. Use the [release route](kb/pages/bashy-release-and-promotion-the-route-from-frozen-candidate-to-p.md) and the current release scripts.

- On the Linux gate lane, run the sealed Bash gate in both modes against all 86 fixture names, the end-to-end and real-image checks and the required Linux regressions. Bound concurrent jobs to the lane capacity.
- In parallel on separate QA resources, run the real-agent checks, DOM smoke and the Windows installer upgrade with Outpost running. Replace both programs in the default installation and verify the service restarts. Keep each result with its revision.
- Before distribution, reconcile failures by name. Stop on any unresolved failure. Build the five targets with the previous release and locked builder. Bind the SBOM, licence and vulnerability receipt to the commit and manifest. Require zero reachable vulnerabilities.
- Verify the draft, local receipt, notes and offline preflight before the development tag and single release workflow dispatch. A source change invalidates the distribution and receipt.
- Run native tiers 1–3 on Linux amd64 and arm64, macOS arm64, Windows amd64 and arm64. Record venue and product failures separately. A product failure blocks promotion.
- Publish the verdict with the pushed umbrella revision, create the three OS QA refs and tag the umbrella candidate. Wait for explicit promotion approval. Compare the promoted checksums and image with the tested artifacts.

## Draft update notes

**Bashy since v1.0.0-rc.59.** Update to get safer Git operations, foreground job control for individual commands, clearer stopped-session notices and a return to the planning board after sign-in. Approval cards group decisions by outpost. The storefront starter shows the pickup order and payment instructions.

**Outpost since v0.14.37.** Update Outpost alongside Bashy for improvements to Windows upgrades and session reliability.

**Limits.** POSIX certification remains open. The foreground stop change covers single commands. Pipelines and compound commands still need separate work.
