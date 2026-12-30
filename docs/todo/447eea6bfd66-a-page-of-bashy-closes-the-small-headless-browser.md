---
id: 447eea6bfd66
kind: task
title: A page of bashy closes the small headless browser because the voice button asks for on-device speech
seq: 1798146377
status: todo
created: 2026-12-30T22:14:10.581019Z
---

Seen in the install check of rc.67-dev on macOS: chrome-headless-shell 1248 ends the page process on /login, /team/ and every page with the chat button ('No binder found for interface media.mojom.OnDeviceSpeechRecognition'). The full Chromium in headless mode and normal Chrome open the pages. Cause: the script of the chat button asks at page start whether on-device speech recognition is available. Agents and tests that take pictures with the small browser hang. Wish: ask only when the person presses the voice button. Test: open /login with chrome-headless-shell.
