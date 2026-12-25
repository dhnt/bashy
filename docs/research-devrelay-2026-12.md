# DevRelay (devrelay.com): what it is and what it means for bashy

Research note, 2026-12-24, owner request. No work is planned from it.

**In short:** DevRelay is a local connector that puts two developer communities,
DEV (dev.to) and Major League Hacking (MLH), inside a person's coding agent.
It is not a competitor to bashy. It is a reference for how a community website
becomes a service to agents, and a possible outreach channel.

## How sure this is

The site could not be opened: the web filter on the network used redirects it to
a warning page, with no reason given. The filter was not bypassed. Nothing was
installed or run, and the installer was not read.

- **Read directly:** MLH's Hacktoberfest 2026 post [1].
- **Search summaries only:** devrelay.com pages [2][3][4] and two users' reports.
  The users' pages [5][6], when opened, did not show the install details the
  summaries gave, so those details are weak evidence.

## What it does

- **Hackathons:** the agent knows which challenge the person entered, helps build
  for it, and submits without leaving the session [1].
- **Partner offers:** it gets partner coupons from MLH during the build [1].
- **DEV:** it drafts posts and searches community posts and comments [2].

## Who makes it

Almost certainly MLH, which DEV has joined [7]. MLH's post says "We just launched
something cool" and links to the site [1], but does not name the maker.

## How it works (from search summaries)

- A local MCP server, `devrelay-gateway`, under `~/.devrelay/bin/`, plus agent
  skills (one user reported nine).
- Agents named: Claude Code, Codex, Cursor, GitHub Copilot, OpenCode, Antigravity.
- Install by a shell or PowerShell one-liner, then `devrelay login` with an MLH
  account. Publishing also needs a linked DEV account.
- `devrelay --doctor` checks the setup.
- The Windows installer is reported to edit the config of every AI tool it finds
  and to schedule daily update checks [4].
- Beta on the home page, "early alpha" on the Hack Week page [3]. Versions 0.1.17
  and 0.1.27 were reported in autumn 2026.

Not found: pricing, source repository, licence, full tool list, independent review.

## What it means for bashy

- **Different job:** nothing found about machines, a mesh, orchestration or a shell.
- **Same direction:** a website offered to agents over MCP and a CLI, as in "The
  agent is the screen" (`CLAUDE.md`).
- **Ideas worth taking:** one install that sets up every agent it finds, skills
  shipped with the MCP server, one `--doctor` check. What bashy already has for
  each was not checked; search first before any story.
- **Not to take:** config edits or automatic updates without the person's consent.
- **Possible use:** publishing bashy articles on DEV and reaching hackathon
  developers.

**Recommendation:** keep it as a reference and possible channel, not a dependency.
Read the installer, and find the licence and terms, before anyone installs it.

## Same name, unrelated

- devrelay.so: turns releases into changelog and social posts.
- murata1215/devrelay on GitHub: remote control of AI CLIs from chat apps.
- YingQiu0871/DevRelay on GitHub: local orchestrator for coding agents.

Other DevRelay pages on shared hosting domains give different install commands.
Whether they are official is not confirmed; do not install from them.

## Sources

1. <https://blog.mlh.com/everything-you-need-to-know-about-hacktoberfest-2026-ai-belongs-to-everyone-mdk>
2. <https://devrelay.com/>
3. <https://devrelay.com/ghw>
4. <https://devrelay.com/install.ps1>
5. <https://dev.to/themukeshdev/ghost-in-the-codebase-bringing-forgotten-code-back-to-life-with-open-source-ai-hacktoberfest-2026-3l02>
6. <https://github.com/yasshhhraj/I-know-a-spot>
7. <https://dev.to/devteam/a-new-chapter-dev-is-joining-forces-with-major-league-hacking-mlh-3kfd> (search summary only)
