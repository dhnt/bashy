---
id: b45bafa683db
kind: enhancement
title: 'Protect credential data at rest: seal what holds values, and ask the owner for sensitive account changes'
seq: 5005
status: todo
priority: p2
labels:
    - account
    - security
reporter: claude
created: 2026-12-21T21:17:17.288096Z
---

Backlog from Sprint 953 on 2026-12-23: it needs the account contract (9ac154e7) first, plus a key store and a recovery path. Next account story after that contract lands.

## Original scope

Owner request, 2026-12-21: protect the account data and file, encrypt and decrypt, and require owner approval. Part of the second half of sprint 953; design with 9ac154e7, build as a follow-on.

What was read on 2026-12-21 (not run):
- The account inventory (BASHY_HOME/accounts/accounts.json, mode 0600) holds references only, never values. Sealing it hides metadata (account ids, emails, endpoints), which is worth little on its own.
- Values rest elsewhere in plaintext on disk: the offline render cache of the secrets vault (yoke pkg/secrets/secrets.go writeCache, mode 0600; its help text says decrypted values persist there), the outpost profile token (agent.json), and the provider tools' own credential files (AWS shared credentials).
- A local seal exists already: the machine-only vault entries are sealed with AES before upload (yoke pkg/secrets/machine.go).
- The approval chain can answer by precedent, so a repeated request does not stop an agent.

Proposed scope, to settle in the design:
1. Seal at rest what holds values, first the offline render cache, with the key in the operating system's key store where one exists; then the inventory, so the two are treated alike. Provider-owned credential files are out of reach; prefer references to the vault over them.
2. Owner approval where it protects without hindering: adding an account or changing its credential reference, any reveal or export of a value, and the first use of an account by an agent that has not used it before. Later uses are answered by precedent. No approval per ordinary use: agents must stay unattended.
3. State the limit in the contract: with the key reachable by the same OS user, sealing stops a copied file, a backup or a stray commit from leaking values; it does not stop a process running as that user. That needs the OS boundary recorded as a later step in 9ac154e7.

Known pitfalls to cover: key loss locks the owner out (recovery path through the vault); a headless Linux host may have no key store (fallback must fail closed or name the weaker mode); every test must run with a fake key store and a fake approver, never a person.

Acceptance: assertions for 1 to 3 added to the account surface contract from 9ac154e7; a test shows the cache and inventory files contain no plaintext value or account id; a test shows first use asks once and the second use does not; follow-on stories sized.
