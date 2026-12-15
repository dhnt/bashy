# Research: AI tools used by CS students and funded startups in the USA

| | |
|---|---|
| Researched | 2026-12-15, about 18:00 UTC (10:00 PST) |
| By | claude-fable5.2, at the owner's request |
| Depth | a quick pass: five web searches, read from search summaries; no primary report was opened |
| For | Sprint 886 (members' directory), whose listers are CS students and whose searchers are small businesses and startups |
| Status | first version; to be revisited and updated |

## Finding

For both groups the short list is the same four vendors: OpenAI (ChatGPT,
Codex), Anthropic (Claude, Claude Code), Cursor and GitHub Copilot.
Students lean to ChatGPT. Startups pay for OpenAI and Anthropic first, then
a coding tool.

## CS students

No 2026 survey was found that ranks tools among US computer science
students specifically. This section is pieced together from general student
data and one small CS study.

| Finding | Source | Date of data |
|---|---|---|
| 84% of students ranked ChatGPT their most-used tool; Copilot and Gemini varied by campus | Inside Higher Ed, multi-campus, 21 tools | April 2026 |
| 57% of US college students use AI in coursework at least weekly | Lumina Foundation and Gallup | April 2026 |
| Coding assistants are used mostly to write code; chatbots are the first choice for debugging | arXiv 2508.04667, 26 US CS students | 2025 |
| ChatGPT and Perplexity were the two most used; Gemini third at about 37%. Undergraduates preferred ChatGPT, graduate students preferred Claude | Kogod School of Business, one campus | spring 2026 |

The Kogod figure for Perplexity is inflated: every student there had the
paid plan free through a campus deal.

## Funded startups

| Finding | Source | Date of data |
|---|---|---|
| OpenAI first, Anthropic second, Replit third. Cursor, Lovable and Emergent also in the top 50. Perplexity 12th. Replit took about 15 times the revenue of Lovable from these customers | a16z with Mercury, spend of over 200,000 startup customers | June to August 2025 |
| OpenAI is the most common purchase; Anthropic leads in total dollars | Brex startup benchmark | May 2025 |
| 50.4% of US businesses pay for AI. Of those, OpenAI 35.2% and Anthropic 30.6%, the gap narrowing | Ramp, all businesses, not startups only | March 2026 |
| Cursor reaches 63.0% of companies that buy AI developer tools and takes 85.1% of that spend | Moss | January to May 2026 |

The two startup-specific sources are from 2025. The 2026 sources cover all
businesses. No Y Combinator data was found.

## Professional developers (the nearest proxy for both groups)

| Finding | Source | Date of data |
|---|---|---|
| Claude Code is the most-used coding tool at work at 39%, up from 18% in January | JetBrains Developer Ecosystem Survey, over 15,000 developers | mid-2026 |
| In January, Copilot led at 29%; Cursor and Claude Code tied at 18% | JetBrains AI Pulse, over 10,000 developers | January 2026 |
| Claude Code overtook Copilot and Cursor as the most-used tool | The Pragmatic Engineer survey | January to February 2026 |
| Codex rose from 0% in early 2025 to about 16% | secondary coverage of the JetBrains survey | mid-2026 |

## How far to trust this

- Every figure was read from a search summary, not from the report itself.
- The JetBrains mid-2026 numbers came through secondary coverage. Two
  write-ups disagree on satisfaction (46% against 41% for Claude Code), and
  the Copilot and Codex percentages were not checked against the primary
  post.
- The student data is general, not CS-specific, except one study of 26
  students.
- Single-campus surveys differ widely: one college reported only 13% of
  students using AI often.
- This market moved fast in 2026 (Claude Code went from 18% to 39% in half
  a year). Treat any figure here as stale after a few months.

## What it suggests for dhnt bashy

The assistants to have verified first are ChatGPT and Codex, Claude Code,
Cursor and Copilot, with Gemini next for students. The backlog story "More
verified assistants" (`e6865745cdf0`) names OpenCode, ZCode, Gemini CLI and
Cursor CLI. Not checked here: which assistants bashy already verifies, so
this does not yet say whether there is a gap.

## Triage applied from this finding (2026-12-15)

**General, not special-cased (owner, 2026-12-15).** Every feature here works
for any member and any team. Nothing is coded, named or gated for one kind
of member: no such role, field, flag or branch.

- **Use cases, all still supported:** CS students; funded startups; small
  business owners; solo creators such as an influencer with followers; a
  small shop for an artisan's work. None is dropped, and the list is not
  the limit of what dhnt bashy supports.
- **Current focus:** CS students and startups. Focus means their workflow
  is the one made to work first and made to work smoothly from start to
  finish: it sets the order of work, who is in the seed and the test
  scenario. It changes no feature and removes no other use case.

Priorities only; no story was closed, moved or rewritten. Asked for by the
owner; applied by claude-fable5.2.

Sprint 839 (store listings):

| Story | Was | Now | Reason |
|---|---|---|---|
| OpenAI directory for ChatGPT and Codex (`032ba2db`) | p1, held | p0, held | OpenAI is first for students and for startups; it is the one leading vendor with no listing |
| Read-only tools also flagged destructive (`45b34ab7`) | p2 | p1 | small, and it gates the Google review; Gemini is the next tool for students |
| OpenCode listing (`5abca4b9`) | p1 | p2 | waits on the vendor; not in any of the data |
| Meta AI connectors (`449715b2`), Muse (`c7b9246e`), ZCode (`12e826bb`) | p2 | p3 | absent from every source |

Unchanged: the Anthropic and MCP Registry listings (reported live on
2026-12-11, waiting to be closed), Gemini Connected Apps (p2, on a vendor
waitlist), the sign-in page with no context (p1), the chat buffer on the
hub (p1), the name change per store (p3).

Sprint 846 (shaping and managing from vendor assistants):

| Group | Was | Now | Reason |
|---|---|---|---|
| Shape a change from the chat: the requirement, propose upstream, fork setup, mid-task steering | p1, p2 | unchanged | this is what a student lister does from the assistant they already use |
| Found and reached through the directory: agents view (`e3ca2045`), a task addressed to a member's agent (`5c40de2d`), identity for agents that cannot be spawned (`4ca3b34c`) | p1 | unchanged | these are how a searcher's request reaches a lister, which Sprint 886 needs |
| Verify live vendor facts (`77e6639c`) | p2 | p1 | it decides what is possible with the students' default assistant before the rest is built |
| Assistant as sprint manager or supervisor: kick-off, status view, parity test, continuity, long-running verbs, verb effects, supervisor routing (seven stories) | p1 | p2 | the owner's own way of working; neither group needs it to list or to find |
| Delegate as a weave run (`8f3d94b2`) | p1 | p2 | same |

Later the same day, on the owner's instruction: Sprint 846 was split into
Sprints 846, 887 and 888 (see `plan-shape-bashy-from-vendor-assistants.md`,
"Split and focus"), and the titles, goals and acceptance of Sprints 839,
846 and 887 were rewritten around the two groups.

Filed, not built: a p1 question on what the Cursor and Copilot agents
offer for listing (`ab97d6ca`), under the owner's rule that an editor gets
no listing of its own.

## To do on the next visit

0. Small business owners are a use case too (owner, 2026-12-15) and this
   note has no data on them: find which assistants they use.

1. Open the primary reports: the JetBrains survey post, the a16z report's
   full top 50, and the Lumina and Gallup study.
2. Find a CS-specific student survey; the MDPI *Computers* paper of 2026
   (248 students) set out to rank coding assistants and was not read.
3. Find 2026 startup-specific spend data to replace the 2025 figures.
4. Compare the list with what bashy verifies today.

## Sources

- [The Pragmatic Engineer: AI tooling 2026](https://newsletter.pragmaticengineer.com/p/ai-tooling-2026?open=false)
- [JetBrains: AI coding agent adoption 2026](https://blog.jetbrains.com/research/2026/08/18/ai-coding-agent-adoption-2026)
- [JetBrains: which AI coding tools developers use at work](https://blog.jetbrains.com/research/2026/04/which-ai-coding-tools-do-developers-actually-use-at-work/)
- [SD Times: AI coding tools in mid-2026](https://sdtimes.com/?p=61292)
- [a16z: the AI application spending report](https://a16z.com/the-ai-application-spending-report-where-startup-dollars-really-go/)
- [TechCrunch on the a16z report](https://techcrunch.com/2025/10/02/a-new-a16z-report-looks-at-which-ai-companies-startups-are-actually-paying-for)
- [Brex: startup software stack benchmark](https://www.brex.com/journal/brex-benchmark-startup-software-stack.md)
- [Ramp: spring 2026 spending benchmarks](https://ramp.com/reports/2026-spring-spending-benchmarks)
- [Moss: AI developer tools spend, January to May 2026](https://www.getmoss.com/vendor-market-spend/ai-developer-tools)
- [Inside Higher Ed: widespread AI use despite skepticism](https://www.insidehighered.com/index%2ephp/news/tech-innovation/artificial-intelligence/2026/04/02/despite-skepticism-widespread-ai-use-cal)
- [Gallup: AI routine for college students](https://news.gallup.com/poll/704090/routine-college-students-despite-campus-limits.aspx)
- [Kogod School: three-year student research report](https://kogod.american.edu/news/ai-at-kogod-a-three-year-student-research-report)
- [The Next Web on the Kogod survey](https://thenextweb.com/news/college-ai-use-spikes-kogod-survey-students)
- [arXiv 2508.04667: how CS students use resources and AI tools](https://arxiv.org/abs/2508.04667v1)
- [MDPI Computers 15(3) 154, not read](https://www.mdpi.com/2073-431X/15/3/154)

## Revisions

| Date | Change |
|---|---|
| 2026-12-15 | First version |
| 2026-12-15 | Triage of Sprints 839 and 846 recorded |
| 2026-12-15 | Split of Sprint 846 and refocus of 839, 846 and 887 recorded |
| 2026-12-15 | Owner's rule added: features stay general; the two groups are one use case |
| 2026-12-15 | Small business owners named as a further use case; this note has no data on the tools they use |
| 2026-12-15 | Creators and artisans' shops named as use cases that stay supported; focus defined as the students and startups workflow working smoothly end to end |
