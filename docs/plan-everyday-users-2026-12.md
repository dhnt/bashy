# Everyday users: survey, target lists and two sprints (2026-12)

Owner request, 2026-12-17: survey the stack, say what would attract and benefit
more everyday users, and file two sprints. Sprint 919 consolidates and verifies
what ships. Sprint 920 expands: assistants, messengers, everyday services and
developer contracting sites.
Sprint numbers are host-local; the cards carry the identity.

This is the plan and the prior-art record for both sprints. Nothing here is
built yet, and the discussion with the owner continues.

**How far to trust the lists.** They come from web-search summaries read on
2026-12-17, mostly not from primary pages. Company filings and CVE records are
solid. Many usage figures and per-product integration details are unverified;
story B0 checks every first target at the vendor's own documentation before
anything is built. Each list stops where the evidence stops, so two are under
the 50 the owner allowed.

## 1. Survey: what ships

| Area | State |
|---|---|
| Commands | About 540 atlas records: 61 builtins, about 175 coreutils, about 304 verbs, of which about 103 are registered by `bashy/examples/defaults` |
| Everyday apps | `today`, `tasks`, `notepad`, `viewer`, `form`, `whiteboard`, `board`; starters `artisan`, `professional`, `storefront`, `household`, `club` |
| Shapeware | Six contracted surfaces in `bashy/shapeware/`; `bashy ui` draws a record for terminal, web, mobile and desktop |
| Assistants | Verified and "should work" rows in `bashy/docs/vendor-integration-status.md` |
| Listings | 12 packages prepared, none submitted (`docs/listings/README.md`) |
| Platforms | Linux, macOS, Windows; the hosted MCP endpoint works from a phone with no install |
| Help | 64 shipped kb pages (`bashy/kb/defaults/pages/`) |

## 2. Survey: where a new person gets stuck

1. **Cannot be found.** No registry or store listing is live.
2. **First run breaks.** The Windows defaults step fails registering Today; the
   free agent does not build on Windows; sign-in lands on a page with no context.
3. **`--help` runs the action** on the service-door verbs and on `song`.
4. **Mail and calendar need a cloud project** created by the person; `calendar`
   is not registered; Microsoft and iCloud are missing.
5. **The phone is read-mostly.** No one-tap approval, no parity without an outpost.
6. **No place for a person's wish.**
7. **Onboarding text speaks to coding agents**, not to a person in a chat assistant.

## 3. Sprint 919: consolidate and verify what ships

Goal: a person who follows a bare link from any verified assistant is set up,
sees Today and can approve from a phone, on Windows, macOS and Linux. No new
features.

| Story | What | Id |
|---|---|---|
| A1 | Track work owned elsewhere: the listings, privacy notice and sign-in page (Sprint 839), one-tap approval (Sprint 910), two items in the bashy store | d887e2b32c6b |
| A3 | Windows defaults step registers Today | d089335de82e |
| A6 | `--help` never executes | a362ef47982a |
| A7 | Bootstrap paragraph for a person with no terminal | 861fe19ecd3d |
| A8 | Mail, calendar and files through the assistant's own connector by default; register `calendar` | 6c5ddbb761b0 |
| A9 | No-outpost parity | 3501f5140a30 |
| A10 | A person's wish through the assistant | 0325a8fa3a6d |
| A11 | One scripted end-to-end run per verified assistant row | 4242d0e4fc7a |
| A12 | Contributor page: how to claim a story, submit it and get paid | 3b6005e74673 |
| A13 | Verify metered service use for a circle, and how a paid item is paid | f104743f6de1 |

## 4. Sprint 920: expand

Starts after Sprint 919. B0 (8c4837cbe812) verifies the lists first.

### 4.1 AI assistants and agent tools (28)

Route: R = takes a remote MCP address; L = local MCP config; closed = no
third-party route found; ? = not confirmed.

| # | Tool | Market | Usage figure found | Route |
|---|---|---|---|---|
| 1 | ChatGPT | EN | 900M weekly (Feb 2026) | R; plan needed is unclear |
| 2 | Gemini app | EN | 1B monthly (Aug 2026) | R |
| 3 | Meta AI | EN | 1B monthly (May 2025) | closed |
| 4 | Doubao | CN | 419M monthly (Sep 2026) | ? |
| 5 | Claude | EN | about 245M monthly, estimate | R; one free custom connector |
| 6 | Microsoft Copilot | EN | 150M monthly, whole family (Oct 2025) | consumer closed; enterprise by admin |
| 7 | Qwen app | CN | 158M monthly (Sep 2026) | ? (platform API supports MCP) |
| 8 | DeepSeek | CN | 123M monthly (Sep 2026) | closed |
| 9 | GitHub Copilot | EN | 4.7M paid | L, R |
| 10 | Perplexity | EN | 100M+ monthly, company figure | R; paid |
| 11 | Grok | EN | 23M mobile (Feb 2026) | R; paid |
| 12 | Yuanbao | CN | 37M monthly (Sep 2026) | ? |
| 13 | Ant AiFu | CN | 35M monthly (Sep 2026) | ? |
| 14 | OpenCode | EN | self-reported | L, R |
| 15 | Cursor | EN | secondary | L, R |
| 16 | Codex | EN | 5M+ weekly (Jun 2026) | L, R |
| 17 | Claude Code | EN | none published | L, R |
| 18 | Kimi | CN | 8M monthly (Q1 2026) | coding tool only |
| 19 | Cline | EN | 5M installs | L, R |
| 20 | Windsurf | EN | 1M+ | L |
| 21 | Le Chat | EU | none | R; free |
| 22 | Manus | both | none | R, L |
| 23 | Antigravity | EN | none | L |
| 24 | Trae | CN, both | none | L; marketplace |
| 25 | Qoder | CN, both | none | L; fed by ModelScope |
| 26 | CodeBuddy | CN, both | none | L; marketplace |
| 27 | Ernie / Wenxiaoyan | CN | none | ? |
| 28 | Zhipu Qingyan, Genspark | CN, EN | none | ? |

Stories: B1a remote MCP batch (5b7a8b262e28); B1b local MCP batch
(f96149712659); B1c China, by listing on ModelScope MCP Square and verifying
Trae, Qoder and CodeBuddy (e610f351af26). Not targets: Meta AI and the DeepSeek
app (closed); the Chinese consumer apps until a third-party route is confirmed.
Open question for B0: whether tools in mainland China can reach a server hosted
outside it.

### 4.2 Instant messengers (22)

| # | Messenger | Market | Usage figure found | Official bot route, free to a person |
|---|---|---|---|---|
| 1 | WhatsApp | EN, other | over 3B monthly (Apr 2025) | business API, paid; bars general-purpose AI assistants since Jan 2026 |
| 2 | WeChat | CN | 1.4B monthly (Q3 2026) | accounts and mini programs for businesses; a DM-only agent plugin since Mar 2026 |
| 3 | Messenger | EN | none | needs a Page and review |
| 4 | Google Messages (RCS) | EN, other | over 1B monthly | verified businesses only |
| 5 | Telegram | EN, other | over 1B monthly (Mar 2025) | yes, with buttons |
| 6 | Snapchat | EN | 956M monthly (Q1 2026) | none |
| 7 | QQ | CN | 533M monthly (Q3 2026) | yes, with review |
| 8 | iMessage | EN | none | businesses only |
| 9 | Microsoft Teams | EN, work | over 320M monthly (2023) | yes, needs a tenant |
| 10 | Discord | EN | over 200M monthly (Dec 2025) | yes, with buttons |
| 11 | DingTalk | CN, work | about 200M monthly | yes, robots and cards |
| 12 | LINE | other | about 194M monthly | yes, capped free tier |
| 13 | WeCom | CN, work | about 100M monthly | yes, robot webhooks; reaches WeChat contacts |
| 14 | Signal | EN | 70 to 100M users | no official route |
| 15 | KakaoTalk | other | none | businesses |
| 16 | Feishu / Lark | CN, EN, work | about 30M monthly | yes, with cards |
| 17 | Slack | EN, work | none recent | yes, with buttons |
| 18 | Viber | other | none | paid |
| 19 | Zalo | other | none | yes |
| 20 | Google Chat | EN, work | none | work accounts only |
| 21 | Matrix | EN | none | yes, open protocol |
| 22 | Mattermost | EN, work | none | yes, self-hosted |

**Owner decision, 2026-12-17: outgoing only.** Story B2a (e6977ae6d2de): a
messenger is one more route of `bashy notify` for notifications, the Today
digest and approve links, first to Telegram and Slack, then WeCom and Feishu.
The bot ignores any message sent to it. The only action from a messenger is an
approve link into the signed approval chain. Link previews are off and no
secret goes in a message or address. Not targets: WhatsApp, iMessage, Signal,
and personal WeChat or QQ through unofficial clients (account bans).

Steering an agent from a messenger was weighed and dropped:

| | Outgoing only | Outgoing plus steering |
|---|---|---|
| For | No path for injected commands; little work | A phone route for people whose assistant takes no connector, which is most consumer assistants in China |
| Against | Those people cannot act beyond tapping approve | Private data, untrusted text and a way out in one place; a hijacked messenger account reaches the person's machine; research measured 10 to 30 percent prompt-injection success against a live gateway |

Public incidents with messenger-steered agents in 2026: gateways exposed on the
open internet in the tens of thousands, a one-click remote execution flaw
(CVE-2026-25253), hundreds of malicious skills in one marketplace, data leaked
through link previews, and device-pairing phishing. Routing inbound requests to
an agent inside a kernel sandbox (the Sprint 918 arrangement) was considered. It
bounds the damage to what the policy allows; it does not stop injection, lets
what the agent can read leave through the chat reply, and needs Linux. The
follow-up todo 582cfe91795e stays in the backlog until the owner reopens it.

### 4.3 Everyday services (50)

Route: M = official MCP server; A = public API a person signs into; B = API for
businesses only; none = browser only; T = terms or enforcement against agents.

| # | Service | Market | Route | # | Service | Market | Route |
|---|---|---|---|---|---|---|---|
| 1 | Microsoft 365 | EN | A | 26 | QuickBooks | EN | M |
| 2 | iCloud | EN | mail and calendar protocols | 27 | Xero | EN | M |
| 3 | WeChat services | CN | B, T | 28 | Square | EN | M |
| 4 | Alipay | CN | B, T | 29 | Wix | EN | M ? |
| 5 | Amap | CN | M | 30 | Typeform, Google Forms | EN | A |
| 6 | Google Maps | EN | M | 31 | Plaid | EN | B |
| 7 | YouTube | both | A | 32 | Instagram, Facebook, Threads | EN | B |
| 8 | Spotify | EN | A, capped | 33 | LinkedIn | EN | A |
| 9 | Notion | EN | M | 34 | X | EN | A, paid |
| 10 | Todoist | EN | M | 35 | Coursera | EN | B |
| 11 | Dropbox | EN | M | 36 | Taobao, Tmall | CN | B, T |
| 12 | Canva | EN | M | 37 | Douyin | CN | B |
| 13 | GitHub | EN | M | 38 | Kuaishou | CN | B |
| 14 | PayPal | EN | M, merchants | 39 | JD | CN | B |
| 15 | Shopify | EN | M, developers | 40 | Pinduoduo | CN | B, T |
| 16 | Amazon | EN | none, T | 41 | Meituan | CN | B, T |
| 17 | Uber | EN | B | 42 | Baidu Maps | CN | M |
| 18 | DoorDash | EN | B | 43 | Fliggy | CN | B |
| 19 | Instacart | EN | B | 44 | Xiaohongshu | CN | B |
| 20 | Booking, Expedia | EN | B | 45 | Bilibili | CN | B |
| 21 | Zoom | EN | A | 46 | Feishu docs | CN | M |
| 22 | Asana | EN | M | 47 | DingTalk | CN | B |
| 23 | monday.com | EN | M | 48 | Gitee | CN | A |
| 24 | Trello, Jira | EN | M | 49 | Ctrip, 12306 | CN | B; none, T |
| 25 | HubSpot | EN | M | 50 | Weibo | CN | A |

Not researched yet (B0): Tencent Docs, WPS, Baidu Netdisk, Aliyun Drive, NetEase
Cloud Music, QQ Music, Didi, Zhihu, Netflix, Duolingo, TikTok.

Stories, each service added as a Bash# skill-script around its own MCP or API:
B3a Microsoft 365 and iCloud (5cd6e365ecb6); B3b Notion, Todoist, Dropbox,
Canva, GitHub (edc2aa846dc7); B3c Amap, Baidu Maps, Feishu docs, Gitee
(5951c2c75669); B3d HubSpot, QuickBooks, Xero (26f15817c57c).

Avoid: Amazon and the consumer side of WeChat, Taobao, Alipay, Pinduoduo and
Meituan (terms and enforcement against agents, merchant-only APIs); payments
beyond read-only; password managers.

### 4.4 Browser extension

Already planned, in this order, and only referenced here: store publication
(Sprint 651), detect and recommend it (5314283410c4), then Sprints 828 and 829.

### 4.5 Developer contracting sites (39 checked; 8 dropped)

Added by the owner, 2026-12-17. The first three categories save a person time;
this one helps a developer or a small shop earn. The person's agent finds
matching work, drafts a proposal and tracks contracts and income. Nothing is
submitted without the person's approval of that one item.

Route: M = official MCP server; A = public API a person signs into; none = no
route found (browser only). Type: market = open marketplace; vetted = screened
network; bounty; board = job board; funding; training = AI-training work.

| # | Site | Market | Type | Size figure found | Route |
|---|---|---|---|---|---|
| 1 | Upwork | EN | market | over $4B volume, 785k active clients (FY2025) | M for freelancers since Aug 2026: search, proposal drafts, contracts; also A |
| 2 | Fiverr | EN | market | 3.1M active buyers (Q4 2025) | M, buyer side only; nothing for sellers |
| 3 | Freelancer.com | EN | market | 87.5M registered (FY2025) | A: projects, bids, messages, milestones |
| 4 | LinkedIn | EN | board | none | none; bans bots, has sued scrapers |
| 5 | Toptal | EN | vetted | "30,000+", own figure | none |
| 6 | Mercor | EN | training | 30k+ weekly contractors (Jul 2026) | none |
| 7 | HackerOne | EN | bounty | $81M bounties paid (Oct 2025) | A, personal token: reports, programs, earnings |
| 8 | Malt | EU | market | 1M freelancers (2026) | none |
| 9 | Outlier | EN | training | none | none |
| 10 | Turing | EN | training, vetted | none | none |
| 11 | Andela | EN | vetted | none | none |
| 12 | Braintrust | EN | vetted | none | none |
| 13 | Contra | EN | market | none | none |
| 14 | Arc.dev | EN | vetted | none | none |
| 15 | Wellfound | EN | board | none | none |
| 16 | Bugcrowd | EN | bounty | none | A ? |
| 17 | Topcoder | EN | bounty | none | A ? |
| 18 | Algora | EN | bounty | $135k paid (Feb 2024, stale) | A |
| 19 | GitHub Sponsors | EN | funding | none | A |
| 20 | Open Collective | EN | funding | none | A |
| 21 | Lemon.io | EN | vetted | none | none |
| 22 to 30 | PeoplePerHour, Guru, Codementor, Freelancermap, YunoJuno, Gun.io, Flexiple, X-Team, Crossover, micro1 | EN, EU | mixed | none | none found |
| 31 | Polar.sh | EN | funding | none | A ? |
| 32 | Replit Bounties | EN | bounty | none; status unclear | none |
| 33 | ZBJ (猪八戒) | CN | market | 32.4M registered (2022 prospectus) | none for freelancers |
| 34 | Epwk (一品威客) | CN | market | 27M registered, self-reported | none |
| 35 | Proginn (程序员客栈) | CN | market, vetted | 1.3M developers, self-reported | none |
| 36 | BOSS直聘 | CN | board | none | none; bans automated accounts at scale |
| 37 | Yuanjisong (猿急送) | CN | market | self-reported, doubtful | none |
| 38 | eleduck (电鸭) | CN | board, community | none | none |
| 39 | Shixian (实现网) | CN | vetted | 30k consultants, self-reported | none |

Dropped as closed, repurposed or unreachable on 2026-12-17: Bountysource,
Gitcoin Bounties, IssueHunt (now security bounties only), Linktion (英选),
OSChina crowdsourcing (开源众包), CODING Mart (码市), JFH (解放号), Gitee
crowdsourcing.

Story B4 (516e7ebe4737), in three tiers that follow the sites' terms:

1. **Read**: search, alerts and tracking of contracts and income, through an
   official MCP or API only. First: Upwork, Freelancer.com, HackerOne, Algora,
   GitHub Sponsors, Open Collective.
2. **Draft**: proposals and messages written locally for the person to read.
   Upwork's terms allow AI help when it is disclosed.
3. **Submit**: a proposal, bid, message, milestone or anything that spends
   credits or money goes through an official write endpoint, one item at a
   time, after the person approves that item. No batches, no unattended loops.

Never a scraper or a driven browser on these sites: Upwork, Fiverr, LinkedIn
and BOSS直聘 ban accounts for it. No Chinese site offers a person an API, so
there is no agent route in that market yet; B0 looks again. Vetted networks and
AI-training platforms do their own matching and offer no route, so a tool adds
little there. Upwork and Fiverr run their own AI assistants; what bashy adds is
one view across sites, in the person's own assistant.

Unverified: every fee figure; the Upwork MCP's exact tools and how it confirms
a submission (from a third-party summary); Freelancer.com's API scopes (from
its marketing page); the terms of most sites beyond Upwork, Fiverr and
LinkedIn; the size and status of rows 13 to 32.

## 5. Not proposed

Already decided: no package managers, signed installers, editor integrations,
desktop or native mobile app, browsable app store, per-audience feature code,
or any stable-release or POSIX claim before certification.

## 6. Owner decisions and the first-adopter plan (2026-12-17)

**Positioning.** dhnt.io/bashy connects contractors and developers with
companies and startups first. It does not compete head-on with contracting
sites: it complements them and integrates where their terms allow. bashy is the
tool for all and the hub for all. Everyone on a piece of work uses dhnt/bashy
for the work and the collaboration; dhnt/bashy is the platform.

**First adopters.** Two routes:

1. Pay for Sprint 920 work, offered on contracting sites for bids.
2. Welcome developers who contribute without pay.

**How it is run.**

1. **The first hour works before it is paid for.** The Sprint 919 essentials
   come first: the Windows first run (A3), `--help` never executes (A6), and a
   short contributor page: how to claim a story, submit it and get paid. The
   verification spike (B0) stays in-house, because it decides go or no-go.
2. **Pay per accepted result; the test is the judge.** A fixed price per story,
   paid when its unattended check passes and the change is merged, under a
   total budget the owner sets. The work goes through bashy's own claim and
   submit steps. That requirement filters low-effort submissions and is what
   makes a contractor an adopter.
3. **Pilot with two or three items** before the whole sprint, starting where
   the contractor is also the user (B4 first). Venue is the owner's choice:
   issue bounties on the open-source repository, a contracting site, or both.
   Each site's rules on communication and payment outside the platform are
   checked before a job is posted (B0).
4. **Unpaid contribution is ordinary open-source contribution.** No job and no
   later pay is promised. What is offered is what exists today: public credit,
   a profile in the directory, and first call on paid items. The same task is
   never paid for one person and unpaid for another: paid items are public, and
   unpaid means working on an item that carries none. How a contributor grants
   rights to their code is decided before the first outside change is merged;
   that question goes to a lawyer.
5. **Every job is also posted in dhnt's own directory**, with "apply through
   bashy" as the route. That is the bridge from the outside sites.
6. **Both sides of B4.** The owner is a client first (post a job, read bids,
   pay), then developers take work. B4 covers both; no new stories.

**Measure of success for Sprint 920:** contractors keep using bashy after the
paid item ends. The count of stories done is not the measure.

Budget and venue are the owner's decisions and are not set here.

## 7. A circle for each paid item (plan only, 2026-12-17)

Owner direction: dogfood the A/O/C model for paid work, one circle per paid
item. This section is a plan. No circle has been created, for this session or
for the sprint.

**The personas, for a paid item.**

| Persona | Who | What they can do |
|---|---|---|
| O, owner | The dhnt account owner | Hosts the work, owns the member list, sets the scope; the only approver |
| C, contractor | The paid developer, with their own outpost | Shapes within the scope; the change becomes a verified candidate on the owner's line |
| A, account member | A helper with no machine in the mesh, such as a reviewer | Wishes and comments only |

The existing rule applies unchanged: a member's change is a candidate, the
check verifies it, the owner approves, and only the owner's line ships.
Requiring an outpost for C is also what makes a contractor an adopter.

**The circle.**

1. Named after the story, for example `work-516e7ebe`.
2. When a bidder is chosen, the contractor is invited into that circle
   (`bashy member invite EMAIL --circle work-516e7ebe`) and accepts.
3. The circle is the access audience for that item's room and its shaped copy,
   and nothing else. A contractor on one item sees nothing of another.
4. On acceptance and payment the member is removed and the circle retired. The
   member list history records who worked on what and when.

Unpaid contributors get no circle; they use the public repository route on the
contributor page (A12).

**Code rights.** Accepting the invitation is the one recorded moment where the
contractor agrees to the terms of that item: scope, price and the grant of
rights to the code. The wording of the terms goes to a lawyer; the circle
supplies the place and the record.

**To settle before the first paid item.**

1. **One circle per member per owner** (owner's view, 2026-12-04). A contractor
   therefore holds one active paid item at a time; closing a circle frees them
   for the next. Kept as the rule for the pilot.
2. **Terms at acceptance.** `bashy member accept` records the acceptance and
   carries no terms today. Either the invitation points at a terms page the
   contractor's agent shows them, or acceptance gains a terms reference. B0
   checks which; this is the one likely product gap.
3. **Scope is per app, not per story.** For a story inside the repository, the
   boundary a circle enforces is the shaped copy and the room. B0 checks whether
   that is tight enough for a paid item.
4. **The beta notice and terms come first** (792149ec, tracked by A1) before an
   outside contractor is invited.

## 8. The offer: cash or service use (plan only, 2026-12-17)

Owner decision. Every paid item is offered with two options, both of them
payment for accepted work. Nothing here is created yet.

| Where posted | Option | What the contributor gets |
|---|---|---|
| A contracting site | Cash | $20 through the site |
| The dhnt directory, a bounty on the repository | Cash | $20 through the bounty venue |
| The dhnt directory, a bounty on the repository | Service | A stated amount of GPU or model use, worth about $30, through the `contributor` circle |

The figures are the pilot's; a larger story is priced by its size.

**Rules.**

1. **On a contracting site the offer is cash only.** Those sites require
   payment to go through them. The service option is offered where no such
   rule binds.
2. **The service is one dhnt runs, not a vendor's credits handed on.** The
   contributor uses a GPU or model service through bashy: metered, capped per
   member, expiring, with an automatic stop. No credential and no console
   access is ever given.
3. **Stated in use, not in money.** A number of GPU hours or model tokens with
   an expiry date. The offer may describe it as worth about $30. dhnt keeps no
   money balance for anyone.
4. **The `contributor` circle** is a standing circle. Taking the service option
   puts a person in it, and it is what grants the metered access. A person who
   takes cash on a contracting site gets the work circle for that item only
   (section 7). With one circle per member, a contributor who takes a cash item
   moves to its work circle and back when it closes.
5. **Section 6 stands.** Unpaid contribution remains ordinary open-source
   contribution with nothing promised, and the same item is never paid for one
   person and unpaid for another.

**To check before the first offer (B0), and for the lawyer.**

- Each contracting site's rules on payment and on arrangements outside the site.
- Whether the programmes behind the capacity allow serving other people from it.
- Service use given for work is payment in kind: what that means for tax and
  for contractor status.

## 9. A developer challenge (plan only, 2026-12-17)

Owner idea, after the Sprint 918 entry: dhnt runs its own challenge to bring
developers on board. Nothing is opened or announced yet, and no story is filed.

**Shape.**

- **Who may enter:** adults; the countries are left open (owner decision,
  2026-12-17). The aim is worldwide entry. Which countries are included is set
  once the tax and prize questions below are answered, and it may be narrowed
  wherever they would be a burden.
- **To enter:** an email address, a GitHub account and a fork of the
  repository ready. The fork means every entrant has dhnt/bashy set up before
  they start.
- **An entry** is an example app built with bashy and submitted through bashy.
- **Judging** is by published criteria only, never by chance: the entry's
  unattended check and its contract pass, then the stated merit criteria. That
  keeps it a contest of skill and dogfoods the stack.
- **Prizes** are small, partly in service use as in section 8.
- **When:** after the Sprint 919 essentials, so an entrant's first hour works.
- **Where:** on an existing hackathon platform for the first one, for its rules
  framework and entry handling. Which platform is not chosen.

A challenge adds attention. It is not a way to get product work done: the paid
items in sections 6 to 8 are that, and they are contracts for accepted work,
not a prize competition.

**For the lawyer, before anything opens.**

1. **Official rules:** sponsor, dates, how to enter, judging criteria, prizes
   and their value, who pays tax on a prize, disputes, "void where prohibited".
2. **Prize law by place:** a skill contest is broadly allowed; whether any
   state or country needs registration or must be excluded, and the countries
   under sanctions that are excluded in any case.
3. **Tax:** a prize is income to the winner; reporting above the threshold and
   the form collected from a winner. Service use counts at its value. For a
   winner outside the United States: the form to collect and whether tax must
   be withheld. This answer decides which countries are included.
4. **Rights to entries:** entrants keep ownership and submit under the
   repository's licence; merging an entry raises the same code-rights question
   as paid work (section 7).
5. **Personal data:** the beta privacy notice (792149ec) covers what is
   collected, kept to the minimum; what entrants in the European Union or
   China add to that.
6. **Not unpaid work:** judged on merit, real prizes, and entry is a condition
   for nothing else.

## 10. Two tracks, and how to reach students (plan only, 2026-12-17)

Owner decision: run both tracks. The purpose of both is to bring as many
people on board with dhnt/bashy as possible.

| Track | Who | Where | What leads |
|---|---|---|---|
| Contractors | Working developers | Contracting sites, the dhnt directory, repository bounties | Paid items (sections 6 to 8) |
| Students | College students, the owner's preferred first audience | The challenge, campus clubs, courses, repository bounties | Service use and public credit, cash as the alternative |

Features stay general (owner, 2026-12-15): nothing is built for students only.
The stories, the circles and the offer are the same for both tracks.

**What leads for students.**

1. Service use: GPU and model time through the `contributor` circle. Most
   students have no paid assistant plan, so the free agent route in the kb
   matters as well.
2. Public credit: a merged change under their name and a profile in the
   directory.
3. Cash, as the alternative.

**Where.**

- The challenge (section 9), and student hackathons that accept a sponsor
  prize in compute.
- Campus clubs that run workshop evenings and look for projects.
- A course whose teacher adopts a set of stories as class projects.
- Repository bounties labelled as good first issues.
- Funded open-source programmes that pay students to work on accepted
  projects, in the English-speaking world and in China. Deadlines and whether
  a young project is accepted are not checked (B0).

**How to start.** One campus or one club, ten to twenty students, one workshop
evening, with a handful of small stories ready to claim. This reuses the
classroom live test (1e9f0aa88a16) and the student apps story (309f2f7a).
Measure: who is still using bashy two weeks later.

**For the lawyer, in addition to sections 7 to 9.**

1. **International students.** A student on a student visa in the United
   States generally may not do paid work off campus without authorisation.
   Whether a paid item, service use given for work, or a contest prize is such
   work. Until answered, the offer to students says so plainly.
2. **Age.** Some first-year students are under 18. Entry and paid items are for
   adults; an age statement is required.

## 11. Start small and fix along the way (owner decision, 2026-12-17)

Both tracks start with a small group in a real setting. dhnt/bashy is used for
the work itself, and what breaks is fixed as it is found.

**Order.**

1. **Before anyone is invited:** the Sprint 919 essentials (the Windows first
   run A3, `--help` never executes A6, the contributor page A12, metered use
   and payment verified A13), the checks in B0, and the lawyer's answers that
   sections 7 to 10 wait on.
2. **The pilot:** two or three paid items for contractors, and one group of ten
   to twenty students at one campus or club.
3. **During the pilot:** every problem a participant meets is reported through
   bashy's own feedback route and triaged. What blocks a participant is fixed
   at once, with its root cause recorded; the rest goes to the backlog.
4. **After the pilot:** widen only when the measure holds: participants are
   still using bashy two weeks after their item or workshop ends.

Nothing in this section starts a sprint or invites anyone.

## 12. Payment: dhnt records, the app pays and is paid (owner decision, 2026-12-17)

In-app payment serves two purposes, and an app supports both:

- **Payout to contributors:** a person is paid for use that improves the app,
  which is shaping it.
- **Payment from customers:** a customer or consumer pays where the app needs
  it, such as an order in a shop. An app that needs no payment asks for none.

Both go through the app owner's own payment provider.

1. **dhnt records a ledger.** For each paid item: who did the work, for which
   app and story, what was agreed, when it was accepted and when it was paid.
   The ledger is a record. dhnt holds no money and moves none, in either
   direction; a customer's payment goes to the app owner's provider directly.
2. **Payment is part of the app itself, in both directions.** The app owner's
   own payment provider pays the person whose shaping was accepted and takes a
   customer's payment where the app asks for one. In-app payment is the
   preferred way for both.
3. **Acceptance triggers it.** The existing rule decides when: the change is a
   verified candidate, the owner approves, and the payout is the owner's
   approved action that follows. Nothing is paid without that approval.
4. **Service use is on the same ledger**, stated in use (section 8).
5. **Where a venue requires payment through it**, as contracting sites do, the
   item is paid there and the ledger records it. In-app payout is for items
   offered on the dhnt directory, as repository bounties, and inside an app.

This refines section 8, rule 3: dhnt keeps no money balance for anyone; it
keeps the record. Earlier designs to reuse and not rebuild: the usage ledger
behind `bashy offer ledger` and the signed receipts in
`sprint-740-master-execution-plan.md`.

**Payment is a shapeware feature** (owner, 2026-12-17). It is not something
each app builds. The existing rules for a shapeware surface apply:

- **One part, every app.** A payment part is built once in the shared kit and
  drawn through `bashy ui`. An app gets it with no view code of its own.
- **Data first.** Each operation (ask for a payment, pay out, read the ledger)
  is a command with `--json` output; the part draws that record.
- **One part, three facets.** The owner sees payouts and receipts, a
  contributor sees what was accepted and paid, a customer sees what to pay.
- **Spec first.** The surface has a contract with one assertion per case
  before any code, and its judge passes.
- **Consent stays with the person.** Every payment and payout is shown to and
  confirmed by a person through the approval chain.

**For the lawyer:** that recording without holding or moving money keeps dhnt
outside the rules for money transmission, and what the app owner's payment
provider requires of the person paid.
