---
id: 8148af1a1740
kind: feature
title: Keep Freelancer work on its venue and check the award before sending it
seq: 4884
status: done
priority: p0
labels:
    - paid-work
created: 2026-12-19T14:37:16.858643Z
assignee: codex-shape
sprint: 934
sprint_id: f13f6f8c-0404-5f83-9204-3d6adc7cc410
sprint_title: Developer as contractor — Freelancer.com bids and direct requests through delivery
closed: 2026-12-19T15:17:08.265852Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T15:17:06.893137Z
---

Contract first. In examples/paid-work job post and job award, the Freelancer path currently advertises a team link, opens a group, requires email and sends a remote award before the local budget check. Separate this from direct applications. Keep Freelancer communication and milestones on that venue. Verify project, bidder, bid, fixed price, currency and budget eligibility before the write using existing connector reads and sprint budget validation. Never assume a GitHub login or email proves a venue identity. After an uncertain response reconcile the remote result before retry. Check that the required dhnt.io onboarding and specification workflow are compatible with the venue before making a commitment. An award is a reference for onboarding only. It grants no access and cannot stand in for sprint acceptance. Preserve the existing directory path. Tests must prove no offsite solicitation or invitation, no remote write on mismatch or out-of-range award, and no duplicate award on recovery. Reuse 928 story 5752b4ae7cf2 for endpoint verification. Document supported access under https://www.freelancer.com/about/terms before enabling live automation.
