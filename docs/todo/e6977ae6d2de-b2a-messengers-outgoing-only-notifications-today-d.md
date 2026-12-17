---
id: e6977ae6d2de
kind: feature
title: 'B2a Messengers, outgoing only: notifications, Today digest and approve links to Telegram, Slack, WeCom and Feishu'
seq: 4739
status: todo
priority: p1
reporter: claude-fable5.2
created: 2026-12-17T10:26:40.764242Z
sprint: 920
sprint_id: 0ccd9ad1-8e0a-5a8a-b4b6-193ba39baf02
sprint_title: 'Everyday users B: expand assistants, messengers (outgoing only) and apps'
---

Owner decision 2026-12-17: outgoing only; no incoming requests. A messenger is one more route of 'bashy notify'. Official bot APIs and robot webhooks only, registered as bashy tools. The bot ignores any message sent to it; the only action is an approve link that opens the signed approval chain (single use, expiring). Link previews off; no secret in any URL or message. Opt-in per channel. Not targets: WhatsApp (bars general-purpose AI assistants, business only), iMessage, Signal, personal WeChat or QQ through unofficial clients. Check: unattended run with a fake channel: a notification arrives, the approve link completes an approval, a message sent to the bot changes nothing.
