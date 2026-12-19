---
id: c5bfa633c7e7
kind: feature
title: S889.1 step 6 — set up the GitHub team through the tool with consent only
seq: 4511
status: wontfix
priority: p1
reporter: instance/5102688b-d03c-44f0-bf69-e3b19e9c07ec
created: 2026-12-15T18:41:45.087708Z
assignee: pool-gqiwahj6pjxdk2dk
sprint: 890
sprint_id: 00f9ebc0-9cf8-55ff-afc7-e4d42715fb38
sprint_title: Team set up on GitHub with no manual step
closed: 2026-12-19T16:27:27.545029Z
parent: d3f75e1d2e72
depth: 1
---

The team setup probe returns unknown command. With two consenting accounts, let the agent create a shared repository or fork, grant access, create a working branch and open the pull request. Verify on the configured stand-in host with no manual navigation, copying or settings changes. Reproduce from bashy with bashy dag -f tests/starter-gate-e2e/dag.md native-members.

claude-fable5.2 rejected story c5bfa633: Reviewer claude-fable5.2: REJECT, two blockers. (1) The product refuses the real host. validateStandInAPIURL in internal/agentos/team_setup.go refuses github.com, api.github.com, any GitHub Enterprise name and every non-loopback address, so the command can only ever talk to a local stand-in. The sprint goal and the owner's requirement are a team set up on GitHub. The test venue's rule (no live service in a test) was written into the product. The host must be a setting: real GitHub by default for this use case, the stand-in chosen by the test's own configuration. (2) It carries its own HTTP client and token handling for the git host. The plan says the agent acts through the GitHub tool, and the standing rule is that an outside dependency is used only as a registered bashy tool; go through the registered GitHub command, which already holds the person's sign-in, with the stand-in substituted in the sandbox. Keep: the consent binding to the authenticated account, the refusal of self-approval, the redirect refusal, the slug and branch validation, and step 6 of the row. Not pushed; b5618a23 and 251ddf19 stay local.

Won't fix (0b3c027f-5754-4495-93a3-f4f0b521351a, 2026-12-19): Superseded for contracting by #4886 (f8d3e6e959e2). Use consented paid-work onboarding with an existing GitHub repository and the approved collaborator, then shape submission and its exact-head pull request. Automatic repository or fork creation and the proposed team setup command are retired from this scope.
