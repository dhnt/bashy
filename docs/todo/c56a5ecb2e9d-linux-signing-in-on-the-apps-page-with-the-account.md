---
id: c56a5ecb2e9d
kind: task
title: 'Linux: signing in on the apps page with the account password is always refused'
seq: 1798146299
status: done
priority: p1
created: 2026-12-30T01:36:13.276308Z
closed: 2026-12-30T03:06:23.512232Z
---

Found 2026-12-29 by the install check of rc.64-dev; same code in rc.63. pkg/hostauth/hostauth_linux.go (yoke) gives the password to unix_chkpwd without the closing zero byte; the helper then takes it as missing (exit 7; with the zero byte 0; Ubuntu 24.04, PAM 1.5.3). The /etc/shadow way needs root. Effect: on Linux no chat can be started and no Team change made in the browser on the computer itself.
Repair prepared: branch s997-linux-login on yoke 3887fa4e. Adds the zero byte, refuses a password with a zero byte inside, test with a stand-in that reads like unix_chkpwd, one real sign-in on Ubuntu (old code refuses, new code accepts, wrong password refused). First merge after rc.64-dev is published, for rc.65-dev.
