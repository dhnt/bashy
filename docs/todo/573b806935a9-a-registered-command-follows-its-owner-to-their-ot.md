---
id: 573b806935a9
kind: story
title: A registered command follows its owner to their other outposts, and can be offered to a circle
seq: 4657
status: todo
priority: p1
labels:
    - rod
reporter: claude-fable5.2
created: 2026-12-16T07:18:11.132208Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

Owner question, 2026-12-16: a script registered with the command verbs saves tokens and time; could it be shared with and reused on another outpost of the same owner, or by members of the same circle?

Inventory (inspected 2026-12-16, so this story is only what remains):
- A registered command is one portable record: 'bashy commands show NAME --yaml' writes it, 'bashy commands add FILE' reads it. Moving one by hand works today.
- Rings exist: the local writable store, and a read-only shared directory mounted through BASHY_COMMANDS_PATH (yoke/pkg/fleet/cli_commands.go, kinds.go). An owner can already point several outposts at one directory, for instance a git repository of records.
- 'sync' is deliberately absent for commands: the code notes there is no endpoint to pull a ring from (cli_commands.go:17-19). Tools and agents have 'sync' for an organization catalog.
- A registered command is offered over MCP on its outpost with no extra step, and the gateway already runs a tool on the owner's outpost for an admitted caller under the effect gate; the tool-as-a-service note gives owner, group and world scopes (docs/design-agent-identity-chain-taas.md, section 5).
- A record declares its effects, which the gate uses.

What remains, just enough:
1. Same owner: registered commands reach the owner's other outposts without a hand copy, by the route the owner's outposts already share data on (no hub storage of the body unless the owner chooses it). A record that depends on a file outside itself is flagged when registered, with the fix (inline the script), since it will not travel. Seen: 'sprint-flow' on the dev box calls a helper file in the home directory.
2. Circle: two ways, both by the owner's choice per command. Use: a member's agent calls it on the owner's outpost through the existing gateway and scope. Copy: the owner offers the record; a member's outpost takes it only after showing its script and effects and getting that member's yes, and records where it came from. A copied command is code from someone else: never installed silently, never run with more than its declared effects.
3. 'bashy commands' shows where each command came from (this outpost, another outpost of mine, a member).

Acceptance: sandbox with two outposts of one owner and one member's outpost: a command registered on the first is usable on the second with no copy step; a non-portable record is flagged at registration; a member can call a group-scoped command on the owner's outpost and is refused an owner-scoped one; an offered copy is installed only after the member's yes and shows its origin.

## Part of auto evolve (owner, 2026-12-16)

"This could be part of self improve too?" Yes: it is the learn part of auto evolve, and it reuses what is there.

Inspected: bashy already counts what agents reach for and do not find. A refused flag is recorded with its count ("asked of this command 4 times on this host; the count is in the wishes file"), unknown commands print a recommendation to register one, and the three-strikes rule says: once ad hoc, twice a candidate, the third time write the reusable thing.

So, on the same records:
1. Notice: when agents on an outpost write a script for the same kind of question a second time (seen from the commands they run and, once Sprint 906 lands, from the OTel stores), auto evolve suggests registering it and offers the command to do so.
2. Count: each registered command's use is counted, by whom and on which outpost.
3. Promote: a registered command used often, or on several outposts or by several members, becomes a candidate story to build it into bashy or ship it as an example; one that nobody uses is offered for removal.
4. Spread: what one outpost learned reaches the owner's other outposts and, by the owner's choice, the circle (the two sections above).
Everything through the normal path: a story, a review, the owner's rules. Nothing installs or promotes itself.

Acceptance addition: a stand-in agent writing the same script twice gets the suggestion with the command; a registered command's uses are counted; one used on two outposts is filed as a candidate once.
