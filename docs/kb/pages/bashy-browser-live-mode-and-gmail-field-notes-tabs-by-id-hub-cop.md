---
id: 01a2933c-6a78-7b9c-8af4-72b7e4e4cb30
seq: 88
form: page
type: gotcha
title: 'bashy browser live mode and Gmail, field notes: tabs by id, hub, copysheet, mail traps'
description: 'Collects the traps of driving a person''s own browser with `bashy browser --mode live`: addressing tabs, timing on heavy pages, the single hub and its profiles, pages that refuse automation and the copysheet fallback, plus Gmail reading and draft-link traps. WHEN a live browser call fails "ambiguous", reads the wrong page, a click does nothing, a site blocks automation, a form needs an upload or CAPTCHA, or a Gmail draft shows redirect links (keywords: tabs new, --id, --active, hub status, --profile, 58082, copysheet, beside, chrome-browser claim, extension, eval, CSP, Gmail connector, google.com/url, authuser)'
tags:
    - browser
    - live-mode
    - extension
    - copysheet
    - gmail
    - forms
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# bashy browser live mode and Gmail: field notes

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The shipped page `bashy-live-browser-extension` covers install, connection and the basic
form-fill flow. `gmail-setup-send-and-verify` covers Gmail setup. This page adds traps.

## Before you touch the person's browser

- The person's live Chrome is a shared resource. Run
  `bashy claim chrome-browser --intent "..." --wait 10m` first and
  `bashy claim release chrome-browser` when pausing or done.
- Search the kb before concluding "there is no agent route" for an external console
  (`bashy kb search "<task>"`). A live-browser runbook may exist, with the person entering
  a 2FA code on the first edit.

## Address tabs by id

- Open a dedicated tab with `bashy browser --mode live --browser chrome tabs new URL`. It
  prints `opened tab N`. Address every later action with `--id N`.
- Never address by a `--url` substring. When it matches two tabs every call fails
  "ambiguous", sometimes with no visible error.
- `--active` addresses the person's focused tab.
- The extension can be attached in two profiles. Commands hit whichever is attached. Check
  the `tabs` count or `eval location.href` before trusting a page read.

## Timing and reading

- Wait 6 to 8 s after `navigate` on heavy single-page apps before reading button state.
- `eval` is blocked by strict-CSP sites (Gmail blocks it through Trusted Types). Use
  `extract` plus `click`, by index for shadow-DOM buttons.
- Where a `text` method is missing, read with `eval 'document.body.innerText'`.
- Radix-style menus need focus plus Enter, not a click.

## The hub, browsers and profiles

- One browser hub on `127.0.0.1:58082` proxies every browser and profile (extension 0.15.1
  or later). Each extension copy dials `/mux` and names its browser and instance.
- Profiles are numbered per browser in `$BASHY_HOME/browser/profiles.json`.
- Select with `bashy browser --browser B --profile N`. `bashy browser hub status` lists
  what is connected. The extension connects on install.
- Older per-browser ports remain only as the fallback when the hub has no `/mux`: brave
  58081, chrome 58082, edge 58084 (58081 plus first letter minus 'b'); safari reserved
  58100.
- A bashy update restarts the hub. The extension reconnects in about 20 s.
- An unpacked extension updated in place can keep running an old cached worker. Opening
  its popup reloads it.
- Branded Chrome ignores `--load-extension`. Edge honours it.

## Runner scripts

- Run browser runner scripts under bashy (macOS system bash 3.2 lacks `declare -A` and
  `mapfile`) and launch them with `setsid nohup ... &`. A plain background job dies with
  the tool call.

## Sites that throttle or forbid automation

- On sites that throttle automation, the agent prepares the page and the person clicks.
  The agent navigates a dedicated tab by `--id`, the person clicks, the agent verifies.
  The kb page is `social-follow-sessions-agent-prepares-the-page-human-clicks`.
- Ask the person for CAPTCHAs, screening forms and uploads instead of waiting. bashy
  cannot upload files: stop at upload fields and before Submit.
- Confirm a submission by its receipt before recording it.
- Browser store pages (the Chrome Web Store, in every Chromium browser, Edge included)
  cannot be scripted by any extension. Chromium hard-codes the store as unscriptable. Read
  them with screenshots (tab in front, extension invoked on it by its icon).

## The copysheet fallback

- When a form cannot or should not be auto-filled, run `bashy browser copysheet FIELDS.json`
  and suggest the sheet and the form side by side in Chrome's split view. The person
  copies, pastes and submits, and keeps control of a reviewable list of prepared values.
- A `type` or `select` on an unscriptable page falls back to this automatically (exit 7,
  `tell_user`).
- Routes for a submission are api, browser, sheet and email. Use the sheet for sites whose
  terms forbid automation.
- Copysheet secrets are by reference. `type --from-sheet` fills same-site fields.
- `bashy browser beside` shows a companion view next to the original page in split view.

## Per-principal profiles and pairing

- One browser profile holds one session per origin. Each principal needs its own profile.
- Pair a CLI principal to a console: `bashy app pair --principal NAME --json --no-wait`,
  then redeem the ticket URL in a per-principal profile:
  `bashy browser --mode probe --probe-url http://localhost:PORT --user-data-dir DIR navigate URL`.
  The CLI principal key is `device:NAME`.
- Capture a sign-in as a secret with
  `bashy browser --headed login URL --cookie token | bashy secret set NAME`, without
  `--success-url`.

## Google account selection

- Google web forms open under the browser's default account. Append
  `?authuser=<address>` to open as the intended account.

## Gmail: reading

- `bashy email read "<query>"` (the claude email.read route) ignored the query and listed
  the recent inbox.
- Alternative: a headless assistant with its Gmail connector:
  `claude -p "<read-only Gmail instruction>" --allowedTools "mcp__claude_ai_Gmail__*" < /dev/null`.
  The same route can send (`reply`, `send_message`): give it the exact body and ask it to
  report SENT or DRAFT ONLY.
- The connector silently withholds some automated mail. A negative connector search is not
  proof of no mail.
- To read a message a person links (`#inbox/FMfcg...` web ids are not API ids): claim
  `chrome-browser`, `tabs new URL`, wait about 8 s, `text --id N`, `tabs close --id N`,
  release the claim.

## Gmail: drafts wrap links

- Drafts made through the Gmail connector store every link (plain body, `htmlBody` anchor,
  bare domain) wrapped as a `google.com/url?q=...` redirect that shows a Redirect Notice
  page. It is not display-only, and there is no connector-side workaround.
- Either leave links out of connector drafts, or fix the body in the person's Chrome:
  1. Claim `chrome-browser`.
  2. `bashy chrome-open` the draft compose URL; address the tab by `--url "compose=..."`.
  3. `browser type 'div[aria-label="Message Body"]' ""` to clear.
  4. Type the text with blank lines written as a single-space line (`"\n \n"`). With
     `"\n\n"` the type check mismatches and its fallback appends a flattened duplicate.
  5. Verify with the connector's `get_draft` FULL_CONTENT or `get_message` RAW.
- Meta+a through keyboard-press does not select the body.
- Opening a compose window by URL (`view=cm&fs=1` with URL-encoded `to`, `su`, `body`
  query fields) also keeps links plain.
