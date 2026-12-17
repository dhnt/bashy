# Everyday users: survey, target lists and two sprints (2026-12)

Owner request, 2026-12-17: survey the stack, say what would attract and benefit
more everyday users, and file two sprints. Sprint 919 consolidates and verifies
what ships. Sprint 920 expands: assistants, messengers and everyday services.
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

## 5. Not proposed

Already decided: no package managers, signed installers, editor integrations,
desktop or native mobile app, browsable app store, per-audience feature code,
or any stable-release or POSIX claim before certification.
