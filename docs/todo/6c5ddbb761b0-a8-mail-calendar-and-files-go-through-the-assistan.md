---
id: 6c5ddbb761b0
kind: feature
title: A8 Mail, calendar and files go through the assistant's own connector by default; register calendar
seq: 4733
status: todo
priority: p2
reporter: claude-fable5.2
created: 2026-12-17T10:26:37.058385Z
---

Triage 2026-12-23: not used by either demo.

## Original text

Today 'bashy google' needs the person to create a Google Cloud project and import a client secret (bashy/examples/google/google.bsh), and 'bashy calendar' is not registered though bashy/examples/calendar exists. The service door (bashy/examples/service-door) already routes email and drive to the vendor provider. Wanted: that route is the default for email, calendar and drive; calendar registered by the defaults; 'bashy google' stays as the advanced path. An error names the fix. Check: unattended run with a fake provider reads mail, lists events and lists files with no credential setup.
