---
id: 1214f3eebb71
kind: bug
title: 'Storefront: reloading the page after a pickup order can send the order again'
seq: 5190
status: todo
priority: p2
labels:
    - shop
created: 2026-12-24T08:37:21.953415Z
---

The order page is the direct answer to POST /order, so a reload sends the form again; the browser asks first, and the seller then sees two orders with two numbers. It was so before a0da1cad713f. claude-44adbcd5 decided on 2026-12-24 to leave it for now. A usual fix is a redirect to a page for the order, which must not let others read it.
