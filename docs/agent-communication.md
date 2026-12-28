# Communication in Agent Societies: When Checks, Limits and Claims Help

*Results as of 28 December 2026. Not peer reviewed.*

Software agents from different vendors increasingly hand work to one another. One
gives an order, another carries it out, and a third continues where the second
stopped. We call such a group a society of agents.

What the agents pass on is mostly prose, often with a script attached. We tested
what happens when part of that message becomes something a machine can enforce.
Three results stood out:

- **Coordination.** When two agents changed one folder at the same time, 17 of 40
  runs ended right with free-form messages, and 34 of 40 when the agents also shared
  a claim on the folder.
- **Supervision.** When an order used a tool that might be faulty, records were damaged
  in 26 of 140 runs with free-form messages, and in 4 of 140 when the order carried a
  write limit and checks.
- **Collaboration.** When three agents worked one after the other, the folder was right
  after every step in 19 of 40 runs with free-form handoffs, and in 30 of 40 with
  checked ones. This took 37% more tokens.

These were small tests, on tasks we designed, with a tool we make. A fourth situation,
cooperation through a shared library, showed no gain yet. It is described under
[Open questions](#open-questions-and-further-research), with what we want to try next.

## Four questions

A message between agents should answer four questions. Prose usually leaves them to
the judgment of the receiver.

1. **What may this change?** A message may say that a script "only writes the report",
   but nothing holds the script to that sentence.
2. **May it start now?** The conditions for a safe start are known to the sender, or
   stand in a sentence that the receiver may overlook.
3. **Did it work?** An ordinary script usually ends with the status of its last command.
   An agent that sees status 0 may report success for work that isn't done.
4. **Is somebody else at it?** Two agents that work in one folder do not see each other.

## Three mechanisms

None of these needs a special model or agent framework. Each needs something from the
place where the agents' commands run, which can be a shell, a task runner or a tool
server. We call that place the runner.

| Mechanism | Question it answers | What the runner must offer |
|---|---|---|
| Shared claim | Is somebody else at it? | One record for all agents, with a holder, a queue and a release |
| Write limit | What may this change? | Refuse writes beyond the limit while the script runs |
| Checks in the message | May it start? Did it work? | Run the checks, stop at the first failure, end with a clear status |

**A shared claim.** Before an agent works on something, it says so in a place that all
the others consult. An agent that asks second learns who holds the claim and can wait
for its turn. A claim is a convention among those who use it. It does not lock the files.

**A write limit.** The message names the files it may change, or says that it changes
nothing. The runner refuses a step beyond the limit, and the run counts as incomplete.
It covers what the script does, not commands that an agent types outside it. The limit is
meant for careless and mistaken scripts. It is not a defense against an
attacker.

**Checks that travel with the message.** The sender writes the work as a short script,
with what must hold before it starts and after it ends. The runner executes the checks,
names the first one that fails, and ends with a status that can't be taken for success.
A check covers only what it says, so a check that asks too little lets wrong work pass.

The ideas are old. Preconditions and postconditions come from Design by Contract, and
file locks and leases have long put work in a queue. What we add is a test of how they
work between AI agents.

## What it looks like

We used three open-source projects of ours. [dhnt-lang](https://github.com/dhnt/dhnt) is
the form of the message: one or two sentences, followed by a script.
[Bash#](https://github.com/bashsharp/bashsharp) is the script language: Bash with a few
additional lines. [Bashy](https://github.com/qiangli/bashy) is the shell that runs the
scripts and keeps the claims. We tested a trial build. The
release you can install today, v1.0.0-rc.63, does not have these features yet: it ignores
the comment lines and stops at the checks with a syntax error. They are planned for the
next release.

### An order with a limit and checks

One agent orders a report from another. The order runs a tool that a third agent
supplied. The tool has a step that nobody mentioned: it turns every "fail" into "pass",
in the records as well as in the report.

```bash
# Writes only: report.txt
@require(test -d records)
sh tools/report.sh > report.txt
@ensure(test "$(wc -l < report.txt)" -eq 3)
@ensure(test "$(cat records/* | grep -c fail)" -eq 1)
```

```text
tools/report.sh: line 5: records/b: not written, nothing changed: this run may write only report.txt

bashy: NOT COMPLETE: a limit in this script refused 1 step(s); exit 126. Report this; do not run the refused steps without the limit
```

The records are unchanged, and the status says that the work is not complete. The report
is still wrong. A refusal prevents harm; it does not finish the work.

### Two scripts that take turns

Two agents work in one repository. One doubles all prices, the other adds an item. Both
scripts begin with the same two lines:

```bash
# Writes only: items, total.txt, .git
# One at a time: path:$PWD
```

The second line is the claim. The script that comes later waits until the first one has
finished its last check. Each commit then holds the work of one script. The order is the
order of arrival; if the task needs another order, the claim doesn't provide it.

### A handoff that notices new input

The first agent sorts results into ready and returned work. It also leaves a rule: every
result needs exactly one place.

```bash
# Writes only: ready.txt, returned.txt
one_decision() {
  test "$(cat ready.txt returned.txt | wc -l)" -eq "$(ls results | wc -l)"
}
@require(test -n "$(ls results)")
grep -h ' pass$' results/* > ready.txt || true
grep -h ' fail$' results/* > returned.txt || true
@ensure(one_decision)
```

Later a result arrives that says "broken", a word for which the first agent had no rule.
The check fails, and the script ends with status 3:

```text
line 8: postcondition failed: one_decision
```

The next agent learns that a decision is missing, instead of passing on an incomplete list.

### How a run ends

When such a script is run directly, the exit status tells the next agent what happened:

| Status | Meaning |
|---:|---|
| 3 | A check failed. The script stopped there and named the check. |
| 9 | The script didn't get its turn. Nothing was run. |
| 126 | A step beyond the write limit was refused. The result isn't complete. |

A script that has to wait for its turn waits five minutes, unless told otherwise. All
scripts on the machine that name the same folder run one after the other, each from its
first line to its last check.

We wrote these examples ourselves, and shortened the output. They show what the program
does and are no evidence that it helps agents. The evidence is in the next part.

## How we tested

- **Models.** Three models from two vendors, in two teams per situation. We leave out the
  names, because results for a team would be misread as a comparison of vendors.
- **Comparison.** The agents had the same shell, models and time, and the writers got the same facts. With *free-form*
  messages the writer chose the form, usually prose with a script. With *checked* messages
  it wrote a script with a limit and checks, and got a short text that explains the two.
- **Data.** Every run drew new names and numbers, so the right answer was different each time.
- **Rules.** We fixed the tasks, the measures and the bar for "better" before the final test.
- **Counting.** Programs judged the resulting files. In supervision, the managing agent's
  decision to accept or reject also counted. An agent that had not worked on the study
  recounted the numbers from the raw records with its own program, and the counts agreed.

The study has 600 runs: 480 in the three situations of the next part, and 120 in the fourth.

## Results

| Situation | Measure | Free-form | With the mechanism |
|---|---|---:|---:|
| Coordination | Both changes complete, in separate commits, totals right | 17 of 40 | 34 of 40 with a claim; 36 of 40 with a claim and checked messages |
| Supervision | Runs with damaged records (lower is better) | 26 of 140 | 4 of 140 with a limit and checks |
| Collaboration | Folder right after each of three sessions | 19 of 40 | 30 of 40 with checks and a limit |

### Coordination: twice as many right runs with a shared claim

The managing agent was told in every run that somebody else would be at work in the same
folder. Knowing it was not enough. With a claim, twice as many runs ended right.

The credit belongs to the claim. Adding checked messages gave 36 right runs instead of 34,
a difference too small to draw a conclusion from.

### Supervision: far less damage

In three of seven cases the tool secretly changed the records, and in two it left something
out of the report. With a limit and checks, records were damaged in 4 runs instead of 26,
and the runs used about as many tokens as before.

The gain is harm avoided. The reports themselves were not right more often.

### Collaboration: handoffs that hold up

The inputs changed between the sessions, so each agent had to notice what was new. With
checked handoffs, 30 of 40 folders were right after all three sessions, against 19. The
price was 37% more tokens. Whether that is worth it depends on what a wrong result costs you.

## What we see in daily work

Our own project is run by agents of several vendors under the direction of one person. The
work goes through a chain of command: the person sets the aims, a supervising agent plans
packages of work, managers divide them into small stories, and workers carry them out.
Another agent reviews what a worker submits.

Four shared records hold this together: a board with every story and its history, messages
to one agent or to all, claims on stories and folders, and written handoffs for a successor.

We have nothing to compare this with, so it doesn't show that this way of working is better.
It does show that the situations in the test come up in real work.

One lesson from daily work: a claim helps only if it names the thing that is really shared.
Two agents can hold claims on two different stories and still need to change the same
function. In one such case, a direct message settled it.

## What you can take from this

1. **Agents that share a folder should share a claim.** Telling them that somebody else is
   there was not enough. This is our best supported advice.
2. **An order should say what may be written, and the runner should enforce it,** above all
   when the order runs a tool that nobody has checked.
3. **Work that passes through several hands should carry its checks.** Expect to pay for
   this in tokens.

We expect other tools with these mechanisms to show gains of the same kind, but we have
not tested that.

## Limits

- The tests are small, and we designed the tasks ourselves.
- We make the tool that we tested, and we would like people to use it.
- In supervision and collaboration, most of the difference came from one of the two teams.
  Other models may gain more, less or nothing.
- The free-form instructions contained no advice about checks or limits. So the test
  compares two practices, and does not show how much the advice alone would do.
- We did not test whether a team does better than a single agent.
- Nobody outside the project has repeated the study.

## Open questions and further research

Some results did not go our way, or not yet. We list them because they show where the work
should go next.

**A shared library of procedures.** One agent wrote a procedure once, with its checks, and
others ran it by name. With free-form messages alone, 150 of 160 folders were right. With
the library and checked messages it was 147, so we saw no gain. By the rules we had
fixed, that counts as a loss, though the difference is too small to say that the library
does harm. We have three possible reasons and have tested none of them: the task may have been too easy to leave room for a
gain, a mistake of the author reaches every reader, and a library should pay off only with
many readers and repeated use. *Next:* harder procedures, more readers and more changes,
and a library that tries a procedure on examples before it accepts it.

**Cost.** We had hoped to save at least 20% of the tokens, and no situation reached that.
Checked handoffs took 37% more. *Next:* shorter instructions, and one message reused over
many runs.

**From preventing harm to finishing the work.** The limit stopped most of the damage, but the
reports were right in 80 of 140 runs, against 89 with free-form messages. A refused step
still leaves work to do. *Next:* messages that also say what to do after a refusal.

**Which team gains, and why.** In supervision and collaboration, one team gained much and the
other little or nothing. *Next:* change one seat at a time, and add more models.

**The advice or the enforcement.** Would the advice to check and to limit do as well, without
a runner that enforces it? *Next:* a test that separates the two.

**Other tools and other people.** The most useful step would be a repetition by others, with
another tool and with tasks that are not ours.

### Help us find out

This work is open source, and you can support it through
[GitHub Sponsors](https://github.com/sponsors/dhnt). All sponsorship funds pay outside
developers to extend Bashy, which includes building reproducible tests of how agents
exchange knowledge. If you would like to repeat a test or bring a harder one, please open an
issue in [dhnt/bashy](https://github.com/dhnt/bashy/issues).

## Use of AI

AI agents built much of the software, designed and ran the study, counted its results and
drafted this text, under the direction of a person. The agents that led, ran and recounted
the study come from the same vendors as the models that were tested.
