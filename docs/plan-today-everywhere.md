# Today works on Mac, Linux, Windows and dhnt.io

Created 2026-12-28 from the open parts of Sprints 991 and 993. Only what stops
people from using Today. Nobody is assigned and no work starts before the owner
says so.

## Goal

A person installs bashy on a fresh Mac, Linux or Windows computer, opens Today,
and reaches the same Today through dhnt.io and on a phone.

## Order

1. Windows: Today uses the right folder, runs its scheduled jobs and sends
   itself to dhnt.io.
2. Today leaves no build folders behind (4ced5b96795f).
3. A slow Today does not make itself slower (e2e61359bfdd).
4. Opening Today for the first time does not hang a computer with 8 GB of memory.
5. Linux: the first install finishes on a small computer (0ed768532021).
6. dhnt.io: the four failing service tests have a cause and a repair
   (192f93a6ee81).
7. Last: the check on fresh computers, over dhnt.io and on a phone.

## Rules

- A fault found in step 7 joins this sprint only if it stops people from using
  Today. Everything else goes to the backlog.
- The check needs a test version. Building one, a release and any change to the
  live service each need the owner's yes.
