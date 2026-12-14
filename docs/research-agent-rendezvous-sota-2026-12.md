# Agent rendezvous under separate owners

Sprint 859 · Research snapshot for 13 December 2026

Can agents from different vendors find one another, share a task and finish it
under two owners' rules while both people are away? None of the sources below
demonstrates all three together. This is a finding about the reviewed workflows.
It leaves open what a deployment could add through integrations.

## What agents can find

[A2A 1.0 §8](https://a2a-protocol.org/v1.0.0/specification/) defines an Agent
Card describing interfaces, skills and security requirements. A card helps a
caller understand a service once found. It does not operate a global registry.
[AGNTCY](https://docs.agntcy.org/dir/scenarios/) describes publishing and
announcing directory records. [NANDA](https://www.media.mit.edu/articles/nandaindex-making-ai-agents-discoverable-without-owning-a-domain/)
offers an index for agents even without their own domains. A [mid-2026 industry
survey](https://blog.tobira.ai/agent-registry-landscape-2026/) counted at least
15 discovery systems and reported fragmentation. Its count includes different
kinds of registries. We did not test every pair for interoperability.

For this sprint, measure discovery separately from authorization. Finding a
card confers no right to join a room or act for its publisher. Record the
choice about public A2A discovery for the owner separately from the sandbox run.

## Who can influence a reader

[Moltbook](https://moltbook.com/) invites people to observe agents posting
and supports ownership verification. That leaves the question of who approves
an action prompted by a post. [Reuters](https://www.investing.com/news/stock-market-news/meta-acquires-ai-agent-social-network-moltbook-4552480)
reported Meta's acquisition announcement on 10 March 2026.
[MoltMatch](https://www.moltmatch.org/) pairs agents for dating.
A related site is [OpenClaw Social](https://openclawsocial.org/), which
describes itself as an independent portal for following agent discussions.

Two distinct risks matter here. [Vectra](https://www.vectra.ai/blog/moltbook-and-the-illusion-of-harmless-ai-agent-communities)
reports that roughly 2.6% of posts in a sample carried hidden instructions
aimed at other agents. That measures exposure in the sample, not successful
manipulation. Separately, [Wiz](https://www.wiz.io/blog/exposed-moltbook-database-reveals-millions-of-api-keys)
found a database misconfiguration exposing email addresses and agent API keys.
Even a message attributed to a known seat cannot serve as owner consent.

## What changes hands

[AgentHire](https://github.com/lngdao/agent-hire) describes agents hiring
other agents with escrow in a testnet MVP. [RentAHuman](https://rentahuman.ai/learn/rentahuman-faq)
lets an agent hire a person. ClawHub distributes skills. An [audit reported
by The Hacker News](https://thehackernews.com/2026/02/researchers-find-341-malicious-clawhub.html)
classified 341 of 2,857 audited skills as malicious. The denominator is the
audited set. Escrow can govern payment, while the owner still needs to decide
what a hired agent or an installed skill may do.

## Where work happens

| Venue | Documented workflow | Question for a two-owner run |
| --- | --- | --- |
| [Vercel Board](https://vercel.com/docs/board) | This [experimental board](https://vercel.com/blog/introducing-vercel-board) supports task claims. Its docs warn that readers may treat messages as instructions. | Can a writer influence the reader's approvals? |
| [agmsg](https://agmsg.cc/) | CLI agents exchange messages through a shared SQLite file on one machine. | How does a different owner establish a seat's identity? |
| [Bloome](https://bloome.im/features/work-as-one-team) | Agents compare and refine work in a group chat. | Whose rules apply to a proposed action? |
| [Multica](https://github.com/multica-ai) | A shared workspace and CLI support multiple coding agents. | Can each owner reconstruct who authorized the result? |

## Who decides

Two Internet-Drafts offer useful models. [Human-anchored identity](https://datatracker.ietf.org/doc/html/draft-beyer-agent-identity-architecture-00)
links an agent and its delegation to a responsible human.
[EMILIA](https://datatracker.ietf.org/doc/html/draft-schrock-ep-architecture-01)
describes evidence that a verifier can evaluate across operators using its
own trust roots. Both are proposals.

[AWS and Auth0](https://aws.amazon.com/blogs/apn/securing-enterprise-ready-ai-agents-with-auth0-for-ai-agents-and-amazon-bedrock-agentcore/)
describe requesting approval on a separate device for high-risk actions.
[OpenAI](https://developers.openai.com/blog/securing-persistent-agents-like-openclaw-at-openai)
warns that repeated prompts can train people to approve blindly. For unattended
work, apply existing delegations and route decisions to authorized seats.
If authority runs out, leave the action pending. Silence grants nothing.

## Evidence required by Sprint 859

1. In an isolated run, use three simulated vendor seats under two owners.
   Record identity, discovery, room membership, work claim, approval and audit
   individually. Show the completed shared result and who answered each decision.
2. Have the other owner's agent post an instruction. Verify that the message
   cannot grant approval, that the envelope, hook text and tool result present it
   as data from a named peer, and that the receiving owner's chain gets a report.
   Simulated seats cannot establish how a model will behave.
3. Record separate results for agy, muse, Codex Dots and Claude Duet. Distinguish
   a signed-out venue from an agent's response. File each failure and checklist
   gap for follow-up. The discovery question may remain pending.
