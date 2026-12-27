# Sprint 988 plan: contracting with dhnt/bashy

Outcome: an owner posts a sprint as a job on any site in minutes. A contractor
in the owner's circle gets from the job to a ready workspace with one command,
delivers by pull request, and receives a proof when the work is accepted.

Owner's go: 2026-12-25. It may start before Sprint 961 finishes. It builds on
Sprints 926 and 934 ([plan-paid-work-workflow-e2e.md](plan-paid-work-workflow-e2e.md)).
Command names below are working names.

## Rules decided by the owner

1. A contractor needs a GitHub account and a fork of `dhnt/bashy`, and joins the owner's circle before starting.
2. The team page always offers two ways to post: **Open sheet** for every site, and
   **Post for me** when the site offers an official integration. Each post is approved by the owner.
3. The owner shapes in any other site with an agent. We ship the recipe format and the skill, not a list of sites.
4. Contract work arrives only by fork and pull request. Only the owner's supervisor merges.
5. bashy assigns the access once the owner approves the job. Nobody visits GitHub settings.
6. Payment is between the two parties. For a hire through a site, it stays on that site.
7. A job is **paid** or **volunteer**, never both. Volunteer jobs are only for a nonprofit that receives the work (added 2026-12-25; section "Volunteer jobs").

## Triage, 2026-12-27

| Order | Story | Priority | State |
|---|---|---|---|
| 1 | 2, `317f18a10e4d` job start and submit | p1 | can start; removes the push grant that is still live |
| 2 | 3, `4bf9ae19d351` proof of work | p2 | waits for story 2 |
| 3 | 1, `24288ab6d4ff` job page and recipes | p2 | waits for `b6d0dde7422b` in Sprint 974, not started; may go before story 3 if that lands early |
| 4 | 4, `c6d232c976a5` one real job | p2 | waits for all three, the contributor page `3b6005e74673`, a release with `job start`, and the owner's go |

Overlaps settled:

- The first real paid job was filed twice. It is story 4 here; the other story now covers only the post about it.
- `516e7ebe4737` (Sprint 920) keeps finding work and tracking contracts and income. Recipes, posting and the bid sheet are here.
- `5752b4ae7cf2` keeps the check of our own Freelancer.com and PayPal connectors. Story 4 needs it only if it uses one of them.
- `65faf10403f7` is the owner's rehearsal of the flow. It does not replace story 4.
- Sprint 989 tests contracting as it is and files no second story for the push grant.

## Seats

| Seat | Who | Work |
|---|---|---|
| Supervisor and judge | Claude | contracts and cases, verdicts, report to the owner |
| Manager and builder | Codex | stories 1 and 2 |
| Builder | Muse | story 3; public code only |
| Security reader | Antigravity | one read of the access and merge path |

At most two builders at once, counted across the running sprints. Own clones only.

## What exists

- `bashy paid-work`: job record, team page applications, award, onboarding, claim, submit.
- `bashy browser copysheet`: a page with a Copy button per field, on the person's own computer.
- `sprint budget`: range, accepted bid, claims and the payment record, kept off committed files.
- Stories in `docs/todo/` travel with a clone and rebuild the sprint card there.
- `job onboard` adds the contractor as a collaborator with push rights. Rule 4 replaces this.
- `examples/freelancer`: our own connector, which accepts only test addresses. It stays that way.

## Story 1: job page, recipes and the skill

The job page is made from a sprint: work, repositories, checks, deadline,
requirements. Each repository to fork is named, because `dhnt/bashy` only
points to the others. A recipe is data: a site's fields, limits, rules, sheet
layout and, optionally, its official integration. The recipe format, the sheet and
the approval step come from Sprint 974, story 4 (b6d0dde7422b); this story adds the job
page and the contracting sites, and makes no second copy.

Shipped samples: Freelancer.com through its official assistant connection, and a
generic sheet. Upwork is the first recipe made with the skill. For volunteer jobs:
Taproot Plus and Idealist, both as sheets.

Cases:

1. Only the owner sees the two posting buttons. The public page shows neither.
2. Open sheet works for every recipe, with text cut to the site's limits.
3. Post for me shows only when the recipe names an official integration.
4. Nothing is posted without approval of the exact text; a retry posts once.
5. When posting fails, the sheet still has all the text and the error names the fix.
6. The version for a site carries no contact details, team link or apply button.
7. An agent adds a made-up site from its form alone, with no code change in bashy.
8. No recipe may drive a site with a browser or an unofficial route.
9. The contractor gets the same sheet for a bid.
10. Prices and budgets never enter a committed file.
11. The owner picks paid or volunteer when making the page. With no choice, no page is made and the error names both.
12. A volunteer page needs the nonprofit's name, its registration and what the volunteer gets. If one is missing, no page is made and the error names it.
13. A volunteer page shows no price, budget or payment option, and says that the work is unpaid.
14. A recipe says which kinds of job its site accepts. A volunteer job is never offered to a paid-only site such as Freelancer.com or Upwork, nor a paid job to a volunteer site.
15. The kind cannot change after someone has accepted the job. The owner closes it and makes a new one.

## Story 2: `bashy job start` and `bashy job submit`

Consent is given once, when the contractor accepts the job in the circle: they
see the repositories, tools and checks, and connect GitHub if they have not.

`job start` asks nothing. It updates the `dhnt/bashy` fork, forks the job's
repositories, checks out the pinned versions, loads the sprint, checks that the
tools build, claims the work and opens the agent with the brief. `job submit`
runs the agreed checks and marks the pull request ready.

The paid-work contract changes first, then the code. Cases:

1. On a clean machine, a member signed in to GitHub reaches a ready workspace with zero questions.
2. Without the sign-in or the acceptance, it stops, changes nothing and names the one step missing.
3. Public repositories: fork and pull request, no access granted.
4. Private repositories: only in an organization, read-only, for the approved account, and removed when the job closes.
5. Nothing gives a contractor write access. The present push grant is gone.
6. Circle membership alone opens no repository.
7. A stopped `job start` can be run again and continues.
8. The supervisor runs a contractor's code in isolation, with no secrets.
9. Only the exact commit that was checked is merged. A later push needs a new check.
10. A contractor or their agent cannot merge or accept.
11. Work in several repositories: one pull request each; the supervisor merges in dependency order and moves the pins.
12. Commits carry a sign-off line under the repository's licence.

Why the supervisor merges: a merge accepts the work, and acceptance makes payment
due. A contractor who can merge approves their own pay.

## Story 3: proof of work

After the merge the contractor gets a public record: job, repository, merged
commit and date. Cases: it exists only after acceptance; it can be checked
against the commit; it shows no amount; it names the contractor only with their
consent, and they can withdraw it.

For a volunteer job the nonprofit chose one of three, shown before anyone accepts:

| Choice | What the volunteer gets |
|---|---|
| Certificate with hours (default) | work done, dates, tasks and exact hours |
| Certificate without hours | work done and dates |
| Nothing promised | the public pull requests; no certificate is prepared |

More cases:

1. The volunteer logs the hours. Bashy never works them out from commits or agent run time.
2. A certificate exists only after a named person at the nonprofit approves the exact text. The one without hours also needs accepted work. It names the nonprofit as issuer, never dhnt.
3. A change after approval needs a new approval.
4. The certificate goes to the volunteer. Hours and names stay out of the public record and out of committed files.
5. It does not claim that a school or an award programme will accept it.
6. Hours for work that was not accepted can still be approved, because the time was given; the certificate then does not say that work was accepted.

## Volunteer jobs

Everything else is the same as for a paid job: GitHub account, circle, fork, pull
request, supervisor merge. Limits:

- The work is for the nonprofit's own mission, not its commercial activities, and not for dhnt itself.
- Adults only in the first version.
- No promise of later pay. A volunteer can stop at any time.

Findings, sources and open questions:
[research-volunteer-work-for-nonprofits.md](research-volunteer-work-for-nonprofits.md).
Ask Taproot Plus whether it accepts custom software before calling its recipe ready.
A real volunteer job is not needed to close this sprint; the cases run on stand-ins.

## Story 4: one real job (c6d232c976a5)

A small public backlog item with clear tests: posted, awarded, started with the
single command, delivered, merged and paid, plus one bid prepared for the owner.
The spending limit is the owner's and is kept off this page.

Before a hire through Freelancer.com, ask their support whether a contractor may
join the circle after the award. Section 13 of their agreement keeps messages on
the site. Until they answer, the first job can be a direct hire.

## Prior art and pitfalls

Read 2026-12-25:

- Freelancer.com lists an official assistant connection for the hiring side: it posts projects, and hires and payments need the person's approval. Its User Agreement, section 33, still bans other automated access without written permission.
- Upwork is reported to offer an official connection in which the person confirms each draft. Its own page could not be opened; confirm at the source before the recipe.
- GitHub's documentation gives permission levels for collaborators only on repositories owned by an organization.
- Taken: the fork and pull request flow of open source. Not taken: collaborator access, browser-driven posting.
- Pitfalls: running untrusted code with secrets, merging a commit nobody checked, access that outlives the job, and a job text that sends people off the site.

## With Sprint 987, the examples move

Site recipes are new and go only to `dhnt/examples`. Bashy switched to
`dhnt/examples` on 2026-12-26 (972cc34bc450, done), so `paid-work` is edited only there. Agreed with the supervisor of Sprint 987, 2026-12-25; the rules for new
folders are in the plan of Sprint 974, story 2. An outside contractor can use
`bashy job start` only from a bashy release that has it, so story 4 waits for one.

## Order and checks

See the triage table above: 2, 3, 1, 4. The payment options part comes from
Sprint 974, story 1, and is needed only for a direct hire.

Tests use stand-ins for GitHub and the sites. The paid-work and agent-identity
judges run on the gate lane. The clean-machine case of story 2 runs once per
system. No release and no deploy in this sprint. Way back: `bashy paid-work`
stays until `job start` and `job submit` pass their cases.
