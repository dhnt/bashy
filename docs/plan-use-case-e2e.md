# Plan: the student and startup use case runs end to end

Owner request, 2026-12-15. Sprint 889.

## Current coverage (2026-12-19)

The member journey checks anonymous discovery and contact refusal, sign-up
and confirmation of the publisher, owner approval, and installation of
the signed revision. These checks remain in both the native and container
runs. The earlier eight-step design below records the original proposal.

The contracting workflow now starts from a Niwota application or a
confirmed award. Both parties use dhnt.io accounts, a Shapeware spec and a
sprint. The published and paid-work journeys cover those paths. The
selected contractor claims a story, and consented onboarding uses an
existing GitHub repository. See #4112, #4866, #4886 and #4887.

The owner retired the provisional checks in #4509, #4510 and #4511.
Generic member-agent chat delivery, a lease on that chat receipt and
automatic repository creation are outside this workflow. Those capabilities
were never proven by the replacement tests.

## Original proposal

Two of the three use cases already have sandbox end-to-end coverage, on
the gate host, with stand-in accounts and no person present:

| Use case | Existing coverage |
|---|---|
| Solo creator with followers | the blogger row of the four-use-case validation (Sprint 832, story S7): the owner on a satellite, followers on a web assistant with no outpost; `tests/hosted-starters-e2e` runs all six shipped starters, the artisan starter among them, across three stand-in vendors (Sprint 837) |
| Small business: Riverside Bikes | the retailer row of the same validation on the storefront starter; `tests/starter-gate-e2e` runs the Riverside Bikes visitor request through to the owner, with approval, delegation and negative cases (Sprints 794 and 812) |

Related suites that stay green by name: `circle-chat-e2e`,
`contact-card-e2e`, `group-shaping-e2e`, `collaboration-e2e`, `taas-e2e`,
`field-loop-e2e`.

## The gap

The third use case, a CS student and a startup, is new and has no
end-to-end test. Its work is spread over four sprints, each accepted on
its own: store listings (839), the members' directory (886), shaping from
a vendor assistant (846), reaching a member's agent (887). It can pass
every sprint and still stop halfway.

## Change

One more row in the existing harness, not a new runner. It reuses the
stand-in satellite, accounts and vendor program of `hosted-starters-e2e`
and `starter-gate-e2e`.

Parties: a student lister and a startup searcher. This use case requires a
GitHub account for both (owner, 2026-12-15); in the sandbox a stand-in git
host plays GitHub. The requirement belongs to the use case, stated in the
row's data. The workflow stays general: the host is a setting.

Why GitHub (owner, 2026-12-15): it is what makes connecting a student and
a startup smooth. Both already have an account there, so the team can be
set up for them: the shared repository or fork, the access for the other
party, the branch and the pull request. **No manual step**: no page to
open, nothing to copy or paste, no setting to click. A person gives a go
where one is needed (signing in once, accepting the other party, approving
the result); an agent does everything else through the GitHub tool. A step
in this row that asks a person to do anything other than give a go fails.

Path:

1. the student lists a person card and an app;
2. the startup finds both by need from a bare link, with no account;
3. contact is refused with an error that names sign-up;
4. the startup signs up and addresses a request to the student's agent;
5. the student's agent claims it;
6. the team is set up on GitHub for both parties with no manual step:
   repository or fork, access for the other party, working branch;
7. the app is shaped from the student's vendor assistant and the student
   approves;
8. the startup installs a running copy.

The row is data: the parties, the starter, the request and the expected
result. The product code under test is the same as for the other use
cases, and nothing is coded for one kind of member (owner rule,
2026-12-15).

A step that cannot be done yet fails by name. It is never skipped, and the
failure is filed against the sprint that owns the step. The row can
therefore be written now: its first result is the list of steps still
missing.

## Story

| # | Story | Priority |
|---|---|---|
| S1 | The student and startup row in the existing harness; each failing step filed against Sprint 839, 846, 886 or 887 | p0 |

## Acceptance

The row runs with the existing suites on the gate host, in minutes, with
no real account and no person. Every step is reported as passed or failed
by name, and each failing step has a filed story on the sprint that owns
it. The existing rows for the creator and for Riverside Bikes stay green by
name.

**Closed 2026-12-16** by the owner's rule of that day: a sprint closes when
its stories are done, and its acceptance is automated tests of its own
stories. The row is delivered, so Sprint 889 is done. "All eight steps
pass" was never something this sprint could meet by itself; it is reached
when Sprints 887, 890 and 842 close their stories. No separate check by a person is kept for it: use comes after
deploy, and what the person finds in use is redone by shaping.

## First result (2026-12-15)

The row is in `tests/starter-gate-e2e` (bashy `63b2c4e5`). One command,
72 seconds on the native lane, no step skipped:

```sh
bashy dag -f tests/starter-gate-e2e/dag.md native-members
```

| # | Step | Result | Filed against |
|---|---|---|---|
| 1 | list a person card and an app | fails | Sprint 886 (`b4a7f7bd`), Sprint 839 (`9c8b37d5`) |
| 2 | find both by need, no account | fails | Sprint 886 (`db4d4ca0`) |
| 3 | refused contact names sign-up | fails | Sprint 886 (`af0f9a91`) |
| 4 | sign up and address a request | fails | Sprint 887 (`fa6cae3c`) |
| 5 | the agent claims the request | fails | Sprint 887 (`d4acb8c6`) |
| 6 | team set up on GitHub, no manual step | fails | Sprint 890 (`c5bfa633`) |
| 7 | shape from the assistant and approve | passes | |
| 8 | install a running copy | fails | Sprint 842 (`2c0a94bd`) |

One of eight passes. The existing rows of the same suite still pass on the
native lane. The container lane on the gate host has not been run.

Step 3 fails in a telling way: contact is refused, but as an unknown
recipient, with no mention of signing up.

## The real case: dhnt inc. (owner, 2026-12-16)

The sandbox row above uses stand-ins. The real-world example of the
startup use case is dhnt inc. itself, and its owner is the first user:

| What a startup has | At dhnt inc. |
|---|---|
| A founder who directs and decides, often away from the desk | the owner, from a vendor assistant on a phone or in a browser |
| Several machines, mixed systems | a macOS dev box, a Windows host with a Linux subsystem, a Linux build and gate host |
| Seats in the vendors' plans, not metered keys | subscription sign-ins for five agent tools |
| GitHub for the team's code | yes |
| Agents doing the work under a chain of command | stewards per outpost, sprint managers, workers, the owner's assistant |
| A real budget | a metered link and plan quotas |

A startup feature is not done on the sandbox alone: it must also work for
dhnt inc. in daily use. A requirement that dhnt inc. meets in real work
(a native Windows machine serving a worker, a worker on a subscription
sign-in, signing in a tool on a machine with no screen, steering from a
phone) is a requirement of the use case. The features stay general for
any member or team.

## Not in this plan

A new runner, new features, or new tests for the two use cases that are
already covered.
