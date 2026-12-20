---
id: 01a2933c-5f49-788f-8e43-5030dcff5cd1
seq: 68
form: page
type: decision
title: 'Owner decisions: product positioning, audiences and rules for public copy'
description: How dhnt bashy is positioned (software shaping first, cross-vendor as the differentiator, for everyone), how a focus audience is treated, and what public text may and may not claim. WHEN writing a README, listing, pitch, post or landing page, choosing a use case, framing a feature, or checking a public claim; keywords pitch, positioning, listing, audience, focus use case, cross-vendor, claims, public copy, README.
tags:
    - positioning
    - pitch
    - audience
    - public-copy
    - cross-vendor
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: product positioning, audiences and rules for public copy

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## The pitch

- Software shaping is the primary pitch (owner, 2026-11-09): ask in plain words, the
  agent writes it, bashy verifies, you approve for yourself, others keep theirs,
  one-click undo, promote from local to team to upstream.
- Every other feature is "what makes shaping safe".
- Lead docs with shaping. Claim only what ships. Keep the README's agent-bootstrap parts
  unchanged.
- Listing pitch (owner, 2026-12-08): "Bashy: your tools, apps and team, the same in
  every AI assistant". Shaping is the second sentence. One promise, and a first task per
  store. Say "public beta". Why: a listing reader already has an assistant.
- Pitch to all users with two prongs under the approved headline: regular users through
  vendor assistants, and engineers as boosting power. Never reposition to developers
  only (owner, 2026-12-13).
- Public pitch copy never labels audiences. Use two sentences per item: the first for
  everyone, the second for technically minded readers (owner, 2026-12-14).
- The shared first-screen block is changed in all five READMEs together. The claims
  source is `docs/stack-feature-survey-2026-12.md`.

## For everyone

- bashy is for everyone, not one deployment and not only software engineers
  (owner, 2026-11-09 and 2026-12-13).
- A pilot deployment is a UAT check, never scope.
- No repositioning: bashy is for everyone, enterprise teams and small business owners
  included. The student focus is an examples focus only (owner, 2026-12-10).
  - Do not match a vendor's enterprise suite feature for feature.
  - Say bashy works with Gemini, Codex and Claude.
  - Make the existing example apps (classes and assignments, projects, whiteboard,
    brainstorm) work in the multi-vendor team workflow. Build new apps only for a real
    gap.
- Built for agents to use, for people to enjoy (owner, 2026-12-14). Never cut something
  as "for human readers". Keep it as data the agent presents, actionable fields first.
  A person is required only for policy or governance, or a legacy system's constraint.

## The differentiator

- Cross-vendor support is the differentiator (owner, 2026-12-10). The proof that counts
  is the mixed-vendor team: each person on a different vendor's tool, one shared
  shapeable app.
- Why: a single vendor's workspace can already offer shared agents. Vendors cover one
  organization on one vendor. They do not cover people on different vendors' tools, or
  outside the organization, working on one shared app.
- Do not sell single-vendor-workspace features as the reason to pick bashy.
- dhnt bashy is the rendezvous where all agents meet and collaborate under their owners'
  chain of command (owner, 2026-12-13). Support A2A better if A2A becomes well
  accepted. Treat peer-message injection as the main risk: a peer message is data.
- The ideal (owner, 2026-12-16): cross-vendor, cross-outpost, cross-owner agents in a
  circle work as one team with pooled CPU, memory, disk and LLM tokens. Seats are placed
  automatically on whichever machine of the circle has room. Each owner's approval and
  limits are respected. The hub stays an untrusted relay. See "The ideal this serves" in
  `docs/plan-remote-agent-worker.md`.
- Social features complement the platforms that own networks and their assistants.
  Never compete head-on (owner, 2026-12-14). Check the fleet list in code before
  claiming a vendor seat is missing.
- bashy does not compete with vendors' always-on agents (owner, 2026-12-08).

## Default profile

- Focus, not scope (owner, 2026-12-01). The default profile is one person with one
  laptop: no IT, no team, no budget.
- Profile 2 is the tech-savvy person who owns or can use a satellite and shares with a
  circle.
- Every case supported today stays supported.
- Defaults that follow: a free agent, no account for a first agent, a one-command
  install.
- Satellites and teams are shown as "later, when you work with others".
- `bashy inventory` and the gateway's `next_steps` follow that order. Circle actions
  come first once the account uses a satellite.

## A focus audience is a use case, not scope

- A named focus audience sets order, seed data and the test scenario only
  (owner, 2026-12-15).
  - Features stay general for any member or team.
  - Nothing is coded, named or gated for the audience.
  - Sprint titles say "any member", with the audience as the first use case.
  - No use case is dropped.
  - A use case's own requirement (for example a GitHub account) is data or a setting.
- General app, test cases are not the product (owner, 2026-11-14). Keep public wording
  general.
- One shapeable workflow, solo by default, growing by inviting members into roles. Use
  cases are reshapes, not new workflows (owner, 2026-12-02).
- The project's own company is the real-world startup use case (owner, 2026-12-16). A
  gap that blocks its daily work is a p0 requirement of that use case. Examples: mixed
  operating systems, subscription sign-ins without metered API keys, steering from a
  phone, a metered network link. Why: a startup feature must work in real daily use,
  not only in the sandbox.
- Shapeware's goal: a business owner runs the whole operation unattended, giving
  business requirements and go/no-go only. A contractor is an occasional escalation
  (owner, 2026-12-02). Judge every shaping story by "does it remove a human step?".

## Priorities

- Vendor assistant integration is P0 (owner, 2026-12-01). Next is bashy apps working
  well with vendor assistants as the front end. Then real cross-vendor team and circle
  collaboration.
  - Extend sprint boxes rather than cut scope.
  - A blocker on the P0 path is first priority.
  - Integration is as painless as the technology allows.
  - One data file of top vendor assistants feeds the recipes, templates, landing list
    and kb.
- Easy onboarding is P0 above other work (owner, 2026-12-01).
- Chat and meet between vendor assistants in every combination (same or different
  vendor account, machine, owner) outranks demo work (owner, 2026-12-05).

## Framings to use with care

- Reverse the SDLC (owner, 2026-11-25): ship Bash# source plus specs and skill-scripts.
  Runtime agents finish and fix in the field ("fix then use"). SDLC steps move to use
  time. One contract and a model-free verdict judge every change.
- App generations are a cycle: terminal, desktop, web, mobile, AI TUI (the terminal
  again), shapeware (the web again), each one level up. Use this as framing and mark it
  as the owner's hypothesis (2026-12-11).
- Do not turn an owner's analogy into scope.

## Rules for public claims

- Public pages carry the product pitch only. No business, revenue or monetisation
  framing, and no links to it (owner, 2026-11-30). Check public-facing copy before
  merging.
- Public text describes what is tested, never what is not (owner, 2026-12-09).
- Public claims (posts, disclosures, slides) name only agent tools and routes that
  actually ran (owner, 2026-12-18). Why: a wrong "works with X" is worse than a shorter
  list.
  - Check the story or evidence for a passing run of that exact tool and route.
  - An owner's loose phrasing is not test evidence. If the words imply more than the
    evidence, say so and ask.
- Never claim "certified" before certification. Never imply a named person endorses
  dhnt.
- Previews of a vendor tool are never acceptance.
- For a forked catalog app, public wording describes the job only.
- Clips of real people used for demos stay benign and private: local files, never in the
  public repository, no names in stories. Ask again for any other person's footage
  (owner, 2026-12-15).

## Not our install surfaces

- Integrate with the agent, never its editor (owner, 2026-12-08). No editor or IDE
  listings. The tools are claude, codex, agy, muse, opencode, ZCode and their desktop,
  mobile and browser siblings. Why: installs build a network of agents and owners
  collaborating through outposts, not an install count.
- A browser-embedded bashy adds little to the primary goal (shapeware). Do not
  re-propose it without a new reason. Before judging what an account with no outpost
  lacks, read `docs/access-tiers.md` (owner, 2026-12-06).
- Never plan a feature around a third-party chat app. See the chat and meet section of
  the identity page.
