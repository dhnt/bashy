# Plan: four findings from the 2026-12-16 retro, built now

Owner direction, 2026-12-16: file the four as stories and build them; do
not hoard them in the backlog. Sprint 903.

Each is general: for any person, team or organization using dhnt bashy.
The day's work at dhnt inc. is the evidence, not the scope.

## G1. Accepting a story is the merge; unreviewed work never sits on the shared main line

**Seen.** Accepted, rejected and unreviewed commits were mixed on one
local main of a shared checkout. From that single fact: a feature was
withdrawn after three rejections (a rollback), a branch was built on
rejected code, managers passed "must not reach origin" lists by hand, and
commits were refused by claims held for other work.

**Change.** A worker's story lives on its own branch in its own workspace
until review. `sprint accept` is what merges that branch onto the
repository's main line and pushes it (and bumps the consumer pin where the
story names one). `sprint reject` leaves the main line untouched, so there
is nothing to undo. A sprint worker's commit to the shared checkout's main
line is refused with the fix named.

**Test.** Sandbox: an accepted story appears on main exactly once; a
rejected one never does and its branch stays for the rework; two stories
accepted in either order both land; a direct commit to main by a worker is
refused with the command to use.

## G2. "Does bashy already do this?" has an answer

**Seen.** Three times in one day an agent planned something that existed:
a worker on another outpost (built two days before), installing an agent
tool (bashy does it on first launch), an approval route (it did not
exist, and was promised). The knowledge base search returned nothing
relevant for either question when tried afterwards, and no command
searches what is shipped.

**Change.** One verb, with data output and MCP, that takes a need in plain
words and answers from what is actually there: the command atlas and each
command's help, the tool and agent registries (including that a tool
installs itself), the knowledge base, the design index, and finished
sprints. It answers "yes, use this", "partly, this exists and this is
missing", or "nothing found", each with the evidence it read. The sprint
and todo verbs call it when a new item is filed and show what exists
before the item is created. The verb's name is the implementing agent's
choice.

**Test.** The day's three questions, asked in an agent's own words, get
the right answer with the command to run. A need nothing covers says so.

## G3. A status line names what it checked

**Seen.** Five wrong turns came from a proxy stated as a verdict: "not
installed" (only PATH was checked), a steward "live" (a heartbeat), "1/1
stories closed" (a count), "stagnant" on a sprint with three submissions
waiting for review, and processor time of a client process.

**Change.** The rule, in the shipped guidance: every status says what it
checked, as `agent verify` already does with "structural" and "live". In
data output a status carries an `evidence` field (structural, live, count,
progress). Fixed with it: the agent tools in `commands show`, and the
stagnant flag (a sprint with submissions waiting is "waiting for review",
not stagnant). Already filed and joined here by reference: tool verify for
managed tools (`2e219f5567cd`), the sprint card (`5656fad2eefc`), steward
progress (Sprint 895).

**Test.** Each of the five returns the right word in the day's situation;
a new status verb without the field fails a check.

## G4. The fix an error names is run by a test

**Seen.** bashy prints a machine-readable fix after a failure. That day it
proposed registering a command named `timeout`, proposed a shaping wish
for a refused commit, and told a person to rerun an approval with a flag
that is then refused. The rule "every error says how to fix it" is checked
only by reading.

**Change.** A harness that, for a set of provoked failures, takes the fix
the error names and runs it in the sandbox: the fix must exist, be
accepted, and move the failure forward. A failure with no real fix prints
none. The set starts with the three above and the refusals of the
approval chain, and grows from the feedback records.

**Test.** The harness fails on the three seen that day before their repair
and passes after; a new error whose fix does not run fails the gate.

## Order

G1 first: it removes a class of the day's problems and makes "roll
forward" hold by construction. Then G2, G4, G3.

## Not in this plan

Anything for one machine or one team; new seats or stores.
