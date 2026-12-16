---
id: 3e368ca553ea
kind: bug
title: 'bashy record: an audio take is saved as MP4 under the caller''s .webm name; a reported failed take was not reproduced'
seq: 4662
status: todo
priority: p1
labels:
    - record
created: 2026-12-16T07:28:28.785942Z
---

Observed 2026-12-15 on the dev box (macOS, Chrome as the default browser).
1. The person at the computer reported that `bashy record audio --script FILE --max-seconds 25 --out X.webm --timeout 420` did not record their voice; the command ended with "no audio arrived within 420s". What they saw on the page is not yet known.
2. Not reproduced: with the same arguments, driving the page's Start, Stop and "Use this" buttons through the browser tool recorded 12.9 s, uploaded it, and the command printed the path (mean -24 dB, max -4.7 dB, real sound). The page reported "microphone ready", the audio track was live and unmuted, and both audio/mp4 and audio/webm recorded data.
3. Confirmed defect: the page picks audio/mp4 in Chrome, and the take is written to the caller's --out name as is, so X.webm holds an MP4 container with Opus. Tools that go by the extension are misled.
4. On timeout the error is also followed by a second line, "assignment mismatch: 1 variable(s) but 0 value(s)", and names no fix.

Root cause of 1: not identified. Next step: ask the person which step failed (page not seen among many tabs, Start, the countdown, "Use this"), then check whether the page takes focus when it opens.

Expected: the take's extension matches its container (or --out is rejected when it does not), the timeout error says what the page was waiting for and the command to run again, and the page is brought to the front.

Verification: tests for the extension rule and the timeout message; a browser-driven take as in 2.
