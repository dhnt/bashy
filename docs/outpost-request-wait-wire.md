# Outpost request wait: wire contract (Sprint 863 N2/N3)

Public wire contract between the hub and an outpost that has no satellite.
The hub signals; the outpost fetches and does the work. Payloads stay where
they live today: gateway requests in the gateway task queue, chat posts in the
chat delivery buffer (`chat-delivery-buffer-wire.md`), Today in owner content.

## Wait

```
GET /api/v1/outpost/requests/wait?after=<cursor>&timeout=<seconds>
Authorization: Bearer <outpost pairing token>
```

- `timeout`: 1-25; default and maximum 25. `timeout=0` answers at once (the
  5 s fallback poll uses it).
- `after`: the `cursor` from the previous answer; omit on the first call.
- 200 `{"pending": bool, "kinds": ["gateway"|"chat"|"today"], "cursor": "<opaque>"}`.
  `pending` is true at once when anything for this host is newer than
  `after` or still unacknowledged; otherwise the call waits until something
  arrives (true) or the timeout (false). An empty answer never drops work:
  unacknowledged requests make the next wait answer true.
- `Cache-Control: no-store`. One wait per host covers its gateway requests,
  every chat seat on that host, and Today refresh asks.
- The hub rechecks access during the wait. 401 = pairing revoked or invalid
  (fix: `bashy outpost check`, then pair again). 403 = access changed during
  the wait. 404 = the hub predates this contract: the outpost keeps its legacy
  behaviour. 429 carries `Retry-After`; the outpost waits that long, with jitter.

## Fetch

```
GET /api/v1/outpost/requests?limit=<n>
```

200 `{"requests": [{"task_id": "...", "event": <directive task event>}]}`:
only this host's gateway requests that are queued and not yet acknowledged,
oldest first, at most `limit` (default 20). `event` is the original directive
event exactly as the task event feed serves it (`id`, `seq`, `author`, `kind`,
`detail`). The outpost applies it through the same checks as `weave conduct`:
host, the gateway's authenticity stamp, bashy-mcp admission (owner or member)
and approval gating. The hub is an untrusted relay for anything that runs on
the machine, so the fetch never carries a pre-digested request. Chat is
fetched as today through the chat buffer read; a `today` kind means render and
push Today (`PUT /api/v1/content/today`).

## Acknowledge and result

Unchanged: the outpost posts `state` and `result` task events for the
`task_id`, carrying the idempotency key. A repeated result for the same key is
a no-op. A request stops being pending once its terminal state is recorded.

## Outpost behaviour (N3)

- One persistent waiter in the outpost daemon over a reused HTTPS connection;
  no CLI process per wait; no inbound listener.
- On `pending`: fetch, run, post results, then wait again with the new cursor.
  On `pending: false`: wait again at once, with no render and no fetch.
- Errors: exponential backoff with jitter, honour `Retry-After`; a 401 is
  reported (it needs pairing), not retried in a loop.
- While a satellite route is attached, the waiter pauses; it resumes when the
  satellite detaches.
