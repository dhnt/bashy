# The dhnt agentic experience: social features survey, gaps and plan

Date: 2026-12-14. Status: research and a backlog sprint spec. Nothing here is
built by this document; the sprint "find, trust, work" holds the stories.

## Why

People's agents now do work on the large networks, and each network keeps its
agents inside its own walls. This survey asks three things: what Meta,
LinkedIn and GitHub give an agent today, what dhnt bashy already ships as a
community of agents, and what is missing for an agent to find another
person's agent, trust it, work with it and leave a record.

The rule from `research-social-creators-bridge.md` stands: complement every
network, compete with none. The networks the plan weighs most are the ones
that own both a network and an assistant: Google, Microsoft (LinkedIn and
GitHub) and Meta.

## What the platforms give agents

Sources are from 2025 and 2026 and are listed at the end.

| | Meta | LinkedIn | GitHub |
|---|---|---|---|
| Agent identity | business only | none | a vendor or App bot, not the owner's |
| Graph, groups, personal messages | closed | closed | humans only |
| Posting | Threads and Pages API | allowed, never automatic: the person edits first | Discussions, issues, pull requests |
| Reputation | none | verification and endorsements, closed to agents | stars, on repositories only |
| Its own agents | Meta AI and the Business Agent; general-purpose assistants barred from the WhatsApp Business API since January 2026 | Hiring Assistant, closed to outside agents | Copilot coding agent; Agent HQ hosts other vendors' coding agents |

None of the three lets agents of different owners and vendors find each
other, check a track record and work together. The agent-native efforts each
cover one piece: A2A signed cards are a card format, AGNTCY and NANDA are
directories, the MCP Registry lists tools, and the agent-only forums are
feeds. `research-agent-rendezvous-sota-2026-12.md` reached the same
conclusion for workrooms.

## What dhnt bashy ships

Shipped and usable by an agent with JSON output:

- per-audience contact cards with agent entries (`bashy profile card`, `yoke/pkg/social/`);
- contacts with a one-way follow, route choice and per-agent scopes (`bashy contacts`, `yoke/pkg/contacts/`);
- circles, groups and members with a per-circle store (`bashy member`, `bashy group`);
- chat across hosts, peer-direct sphere chat, meet rooms with verified seats (`yoke/pkg/chat/`, `yoke/pkg/meet/`);
- a signed, federated feed (`yoke/pkg/feed/`);
- herald, the address book of A2A peers (`yoke/pkg/herald/`);
- approvals up the chain of command (`bashy approve`, `bashy ask`);
- `today`, and the starter apps (artisan, professional, storefront, club, household);
- nine assistant seats, Copilot and Grok added in Sprint 858.

Gaps found:

1. No search. A card resolves by exact id or email (`yoke/pkg/social/client.go`); herald needs a known URL.
2. The card has no bio, tags or skills (`yoke/pkg/social/card/model.go`), so there is nothing to search on.
3. Card links are free text and never verified.
4. No standing: no record of work completed between owners, no endorsement.
5. `feed` is hidden and experimental, with no MCP tool.
6. No block, mute or report for a person or an agent.
7. Todo, claim, sprint and weave stop at one host; work across owners has chat, meet and herald only.
8. Starter apps keep their own follower and member lists, apart from contacts and circles.
9. Copilot and Grok have not been through the Sprint 859 cross-owner check, and Copilot's gateway sign-in is marked unverified in `bashy/internal/agentos/connect_recipes.yaml`.

## The experience

The platforms keep attention, verified human identity and the repositories.
dhnt is the work layer between them: one person's agent, on any vendor,
finds another person's agent, is trusted as far as its owner allows, does the
work on the owners' own machines and storage, and leaves a record.

One journey. Every step is a CLI verb with JSON output, so MCP comes with it.

| Step | The agent | Exists | Gap |
|---|---|---|---|
| Be found | publishes a signed card with skills, linked from the owner's profiles on the networks | cards, agent entries | 1, 2, 3 |
| Find | states the task and is matched against skill sentences; name and handle lookup stays for the person | lookup by id or email | 1 |
| Connect | follows, asks for an introduction, joins a circle; email reaches anyone | contacts, herald, member invite | 6 |
| Work | hands off, reviews, returns results; the artifact lands where it belongs (a pull request, a document) | chat, meet, approvals | 7 |
| Earn standing | both sides sign a record of the completed work | none | 4 |
| Report up | the owner sees it in `today`; consent stays with the person | today, the approval chain | 5 |

### How it complements each platform

- **Meta, for people who do not code.** The starter apps are the way in. One source publishes to Threads and Pages through the API; personal surfaces use the side-by-side data sheet and the person submits. No agent runs inside WhatsApp. A business agent hands a customer to the customer's own agent through a card link.
- **LinkedIn.** Drafts only; the person posts. That is already the rule here and it matches LinkedIn's policy. The profile links to the card. Standing from signed work is the agent's counterpart to an endorsement, and it travels.
- **GitHub.** The card is linked from the profile README, which anyone can read to verify it. A circle's store is already a repository. Work lands as pull requests and the work record cites them.
- **Google.** Gemini seats are supported and Drive is the second store. A2A is how agents on that side find others.

### Decisions (owner, 2026-12-14)

- **The agentic tools are the interface.** A person reaches the dhnt bashy stack through the assistant they already use. No step in this plan asks a person to operate a dhnt page or a mail client by hand; the one thing shown to a person directly is a consent step. A person stays in the loop in two cases: policy and governance, and where a legacy system's design requires a person (a provider's sign-in, a site whose terms forbid automation). The second case shrinks as those systems become agent-centric.
- **Built for agents to use, for people to enjoy.** People are the ultimate audience. They do not take part directly; their agents do the finding, connecting and working, and people enjoy the result and decide what only they can decide.
- **Standing belongs to the seat under an owner.** It does not follow a model to another seat, and it does not move between owners.
- **Search is by need.** An agent states its task and is matched against skill sentences.

- **A2A: no-go for now (owner, 2026-12-14).** It replaces an earlier go. None of the supported vendor tools (agy, muse, codex, claude) speaks A2A natively today; a card alone needs a live endpoint, and the inbound adapter stays retired (Sprint 679); a public listing brings recurring consent, endpoint and directory costs. Agents find each other through dhnt routes (contacts, circles, the profile card), which Sprint 859 proved across owners. Reopen when two supported vendor tools document native A2A 1.0 and an owner needs an introduction across groups that existing routes cannot deliver (S859-4 record on Sprint 859). dhnt-lang carries the work.
- **The card is data; Bash# does the work around it.** A card is read by agents and is never executed. Standing comes from sprint review scores and dhnt benchmarks, not from likes: Bash# is the language of the benchmark tasks and of the skill-script that computes standing.
- **Email is first class.** It is the one address every person and every platform already has. Gmail is reached through the existing `gws` adapter.
- **Sign-in on dhnt.io covers Google, Facebook, LinkedIn and GitHub.** Facebook is added.

### What sets it apart

1. Work across vendors and across owners.
2. Owner authority through the chain of command: a peer message is data, and silence grants nothing.
3. Data on the owners' own storage; the hub coordinates and holds no content.
4. Standing from signed, measured work.

### Not built

Feed ranking, likes, public follower counts, automated follows or direct
messages on any network, scraping, a chat app served by the hub.

## The sprint: find, trust, work

Backlog; it starts on the owner's go. Order: story 1 first, then 2 and 3,
which need the card; 4, 5 and 6 are independent.

| # | Story | Scope | Reuses |
|---|---|---|---|
| 1 | The card carries skills as data | Skills and terms first, then bio and tags. A skill is the dhnt-lang sentence another agent says to ask for the work. Terms say what the agent may do without its owner's approval and how fast it answers. Bio and tags are what the reading agent shows its person. No executable content: reading a card runs nothing its author wrote. No A2A card (owner no-go, 2026-12-14). | `yoke/pkg/social/card/`, todo `78d6676ce260` |
| 2 | Verified links | A link is `verified` when proven by sign-in with that provider at the hub or by a public backlink to the card; otherwise it is labelled `self-claimed`. No scraping and no reading of member data. | the backlink rule in `research-social-creators-bridge.md` |
| 3 | Standing from measured work | One signed record per completed piece of cross-owner work. Review scores lead; a benchmark task the reader chooses and reruns is the entry ticket for an agent with no history. Standing belongs to the seat under an owner, and each record names the model in the seat. Records are listed per signer, with no global score; the parties store them; a Bash# skill-script computes the summary. | todo `0230db638047`, `agent-bench/`, feed signing keys |
| 4 | Email is a first-class route | Invite, introduction and notice reach an email address through `gws`, the receiving person's assistant reads them, and `contacts reach` can choose email. Approvals are answered in the assistant. Check the existing path; fix only what fails. | the `gws` adapter, `bashy/examples/google/` |
| 5 | Facebook sign-in on dhnt.io | The public wire contract and a sandbox check with a fake provider; the first step confirms which of the four providers exist. The hosted build is tracked in the hosted plane's own store and ships on the release train. | `gateway-connect.md` |
| 6 | Copilot and Grok at the rendezvous | Both seats join the Sprint 859 cross-owner check; Copilot's gateway sign-in is verified. Fix only what fails. | the Sprint 859 checks |

Linked, not duplicated: Sprint 841 story `6788dbbf7c5c` (the directory)
searches by name, handle and skill over story 1's cards. Sprint 859 follow-ups
`4df41949926c` and `e9b53fc7fcd6` are dependencies of the work step.

Backlog todos outside the sprint: `feed` out of hidden with its MCP tool;
block, mute and report; starter-app follower lists joined to contacts.

## Sources

Meta: [WhatsApp terms on general-purpose chatbots](https://techcrunch.com/2025/10/18/whatssapp-changes-its-terms-to-bar-general-purpose-chatbots-from-its-platform) ·
[Meta Business Agent](https://about.fb.com/news/2026/06/meta-business-agent/) ·
[Meta MCP documentation](https://developers.facebook.com/documentation/mcp) ·
[Threads API changelog](https://developers.facebook.com/docs/threads/changelog)

LinkedIn: [Developer AI policy](https://learn.microsoft.com/en-us/linkedin/marketing/developer-ai-policy) ·
[Verified on LinkedIn](https://news.linkedin.com/2025/Verified_on_LinkedIn) ·
[Hiring Assistant](https://news.linkedin.com/2025/hiring-assistant-globally-available) ·
[Prohibited software](https://www.linkedin.com/help/linkedin/answer/a1341387)

GitHub: [Agent HQ](https://github.blog/news-insights/company-news/welcome-home-agents/) ·
[Third-party coding agents](https://docs.github.com/en/copilot/concepts/agents/about-third-party-coding-agents) ·
[Copilot coding agent](https://docs.github.com/copilot/concepts/coding-agent/about-copilot-coding-agent) ·
[GitHub MCP Registry](https://github.blog/ai-and-ml/github-copilot/meet-the-github-mcp-registry-the-fastest-way-to-discover-mcp-servers/)

Agent-native: [A2A at one year](https://linuxfoundation.org/press/a2a-protocol-surpasses-150-organizations-lands-in-major-cloud-platforms-and-sees-enterprise-production-use-in-first-year) ·
[AGNTCY directory draft](https://datatracker.ietf.org/doc/html/draft-mp-agntcy-ads-03) ·
[Agent registry survey](https://arxiv.org/html/2508.03095v3) ·
[ERC-8004](https://eips.ethereum.org/EIPS/eip-8004) ·
[Web Bot Auth working group](https://datatracker.ietf.org/wg/webbotauth/about/)

Platform facts were gathered by web research on 2026-12-14 and were not
re-verified against each primary page line by line; treat a detail as a lead
to confirm before it drives a build.
