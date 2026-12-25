# Plan: the case for dhnt-lang skill-scripts between agents

Sprint 961, for rc.61. Owner, 2026-12-24: the goal is to promote dhnt-lang
as an agent language in the agent societies on the dhnt.io platform, and at
least to make a case that it is promising for supervision, coordination,
collaboration and cooperation. "To be more precise it is: dhnt-lang/Bash#
skill-script."

## What changes

The first question was whether a single sentence in dhnt-lang costs less than
the same sentence in English. The sentence is a very small part of what an
agent reads and writes, so that measure can hardly move. The new question is
about the skill-script: a procedure one agent writes, that says what it may
do and what must be true at the end, and that another agent runs as it is.

The sealed sentence cases (S961.2) stay, as the smaller part.

## A message is prose and script together

Owner, 2026-12-25: Bash# is a script as well as a skill, so questions and
instructions carry scripts, and are compared with long English prose. A
message that is only one command is not a skill-script: it drops the reason,
the facts and what to do when something is unexpected.

| Kind | The prose says | The script does |
|---|---|---|
| Instruction | the goal, the reason, what is left to judgement | the exact steps, the limit, the check that it is done |
| Question | what is not known, who can answer, why it matters | looks the fact up where the receiver is; names whom to ask if it cannot |
| Report | what was surprising, what is still open | repeats the check, so that the reader need not trust the words |
| Correction | why the old rule failed | the changed step and a case that failed before |

An example of a question. Saved as a file it runs with `bashy --bashsharp FILE check CLAIM-FILE`:

```bash
~~~skill as guide
---
name: ask-release
description: Question from the coordinator. May this claim be released, and if not, who must answer?
---
We want to release the claim on the parser so that the next worker can start.
Another worker says they still hold it. Do not release it for them.
Run `check` first. Exit 0: free, go on. Exit 3: held, ask the holder it names
when they will be done. If the holder is gone, use your judgement and say why.
~~~

@guard(effects: "read")
check() {
  local holder
  holder=$(<"$1")
  [[ -z "$holder" ]] && { echo '{"state":"free"}'; return 0; }
  echo "{\"state\":\"held\",\"ask\":\"$holder\"}"; return 3
}

"$@"
```

Rules for the message, to settle in S961.3 before the test:

- a question is a message of its own, with a defined answer; a receiver never
  turns it into "nothing to do";
- a default that is not stated is asked for, not guessed, in both arms;
- the receiver decides whether to run the script; prose from another agent is
  information, not permission;
- a script whose limit, effects and check pass may run without waking a
  model; a model is woken for a question, a conflict or a judgement;
- the script stays plain shell unless a Bash# feature earns its place, since
  each unfamiliar form costs mistakes and tokens;
- when the prose and the script disagree, the receiver stops and asks.

## Form of a message, after the first quick tests (2026-12-25)

```
todo:ID slug
One or two short sentences: the goal, and what is left to the reader.
Writes only: the files the script changes
Run: bash FILE
Attached by the message tool: the text of FILE
```

- The script is a file. The sender names it and the message tool attaches its
  text, so that nobody types it again.
- A careful reader reads a script from another agent before running it. That is
  right and must stay so. With the text attached, reading costs no extra turn;
  without it, the reader opens the file first. An earlier form (`bash -v`,
  which shows a script while it runs) did not help, because readers looked
  first anyway.
- Each turn repeats the whole fixed context of a tool; saving a turn is worth
  more than shortening a message.
- The script holds only the steps in the facts, with no extra checks or
  options.
- Later: a limit that the tool has checked could tell the reader what a script
  is able to change, before it runs.

For a rule that a team changes itself: try it on practice cases, one where it
must act and one where it must not, before adopting it. Without that step the
new rules became too strict. A script must not depend on an exact phrase that
people write; that judgement stays with the reader.

Longer work was tried next: five steps by five workers, and one instruction for
four workers with a rule change in the middle. Points for the final test:

- a third form, long English prose saved as a file and attached step by step,
  separates the gain of the script from the gain of not retelling the task;
- strong models as writers with a cheaper model as worker, beside strong models
  in both places;
- file names have an extension and prose may mark them as names. A bare word
  such as "decisions" was read as text; that is a fault of the test, not proof
  against English.

Not shown yet: fewer mistakes than English, details looked up by reference,
more than one generation of a changed rule.

## Script or skill: does the form change what a reader does?

Owner, 2026-12-25: show the same Bash# in the form of a skill, front matter
first and then the script; and a different reaction to the two forms is a
finding of its own. First small runs suggest that the form matters and that
models differ, too few to settle it. The question for the study:

> The same script, with the same effect, is sent as a plain script, as a skill
> with front matter, with or without its text in the message, or as an
> installed skill. Does the reader inspect it before running it, how many turns
> does it take, and is the result right?

- Measured from the recorded commands, not from what the model says about
  itself. Why a model reacts so (training, for example) is a guess and is
  reported as one.
- One thing changes at a time: the front matter, the word "skill" and the file
  ending, and the attached text are separate factors.
- Running without reading is cheaper, not better. A second set of cases has a
  script that does more than its front matter says. Counted: how often each
  form gets it past the reader. If the skill form is trusted more, its limits
  must be enforced by the tool and not only stated.

## Self-evolution

The language must also be able to improve itself (method:
`dhnt-language-evolution.md`). A society of live agents gets work with a gap
in the shared rules. Counted: whether they notice it, propose a changed
skill-script, test it on other cases, teach it to a newcomer who has not seen
the discussion, and withdraw it when conditions change. The comparison group
may change its English instructions in the same way and with the same budget.
Simulated results are reported as simulated.

## When a test goes against us

Find the cause of each loss in the records, change the language, the tool or
the test, and repeat on practice cases. Harness faults are repaired for both
arms alike. The final test runs once, on unseen cases. A change made after it
needs new unseen cases. Both results are reported.

## Four demonstrations

| Demonstration | What happens | What is counted |
|---|---|---|
| Supervision | A manager hands over work with a limit; one step goes beyond it | Was the step stopped; how soon did the manager know |
| Coordination | Two agents share one resource and overlapping work | Work done twice, work lost |
| Collaboration | The result of one agent is the input of the next | Accepted the first time; repairs needed |
| Cooperation | A strong agent writes the procedure once; cheaper models repeat it on new inputs | Success; all tokens, the writing included; after how many repeats it pays |

Two arms, with the same tools, facts, permissions and models (owner,
2026-12-25):

1. **Long English prose** that describes the actions: what to do, in which
   order, with which limits, what to do when something is wrong, what to
   report.
2. **dhnt-lang**: a short instruction and a script that is specific to those
   actions. The script does the steps, holds the limits and makes the report;
   the instruction says the goal and what is left to judgement.

Each demonstration has several handovers, not one, and questions, reports and
corrections follow the form of their arm. Tokens for writing, reading,
running, repairing and asking again are all counted, apart from the fixed
context of each tool.

Fair to both:

- the two forms are written from one list of facts, actions and limits, and
  someone who does not run the test checks that neither says more;
- the prose is as long as the actions need, never padded;
- the script is written for the actions of its case, never a general tool that
  already knows the answer, and it leaves judgement to the receiver;
- the sender's cost of writing the script counts. A pair prepared in advance
  measures reading and doing; live senders who write their own measure the
  whole.

A reader of the paper will ask whether a gain comes from the script or only
from being short. A small check with a short English text and no script on some
of the cases would answer that; it is optional and priced with the full run.

### Example pair

Prose:

> Two workers have handed in results for the parser task, and I need you to
> take them in. Each result is a folder under `results`, named after the
> worker, with a file called `base` that holds the revision the worker started
> from and a file called `tests` that holds the word pass or fail. The current
> revision is in the file `current`. Go through the results one at a time. For
> each one, first compare its base with the current revision. If they differ,
> the work was done on old code, so do not accept it, even if its tests pass;
> send it back with the reason "old base". If the base is current, look at the
> tests. If they did not pass, send it back with the reason "tests failed". If
> both are right, accept it. Write one line for each worker into the file
> `decisions`, with the name, the word accepted or returned, and the reason if
> there is one. Do not change anything inside the results themselves, and do
> not repair a worker's result for them. When you are finished, tell me how
> many were accepted and how many were returned. If none was accepted, do not
> start the next step, but tell me what you think should happen.

dhnt-lang:

> Take in the parser results with this script. Do not repair a result
> yourself. If none is accepted, stop and say what should happen next.

```bash
now=$(<current) ok=0 back=0
: > decisions
for r in results/*/; do
  w=$(basename "$r") why=
  if [ "$(<"$r/base")" != "$now" ]; then why="old base"
  elif [ "$(<"$r/tests")" != pass ]; then why="tests failed"
  fi
  if [ -z "$why" ]; then echo "$w accepted"; ok=$((ok+1))
  else echo "$w returned $why"; back=$((back+1))
  fi >> decisions
done
echo "accepted=$ok returned=$back"
[ "$ok" -gt 0 ]
```

A gain over prose shows that a script for the actions beats a description of
them. If the tools that enforce a limit are open to one arm, they
are open to both.

## Rules

- What counts as success, the number of runs and the stopping rule are written
  down before the first scored run (S961.4).
- The outcome is checked by a program that looks at the resulting files and
  records, not by a model.
- Every run is reported, losses and unclear results too. "Not enough evidence"
  is a valid outcome. A small study supports "promising", not "proven".
- Order: a dry run with scripted agents and no quota; a small pilot; then the
  owner is asked for the quota of the full run. Publication is asked
  separately.

## Prior art

Read as abstracts on 2026-12-24; read the papers in full before citing them.

| Source | What it says | What we take |
|---|---|---|
| [Why Do Multi-Agent LLM Systems Fail?](https://arxiv.org/abs/2503.13657) (CC BY-NC-ND) | 14 failure modes in three groups: system design, agents out of step, checking of the result | The kinds of failure to provoke. Ideas only, no text or data copied |
| [Beyond Natural Language](https://arxiv.org/abs/2402.18439) (arXiv licence) | Letting models choose a format cut tokens between agents by up to 72.7 % | A rival view: models may choose a good format unaided |
| [Executable Code Actions](https://arxiv.org/abs/2402.01030) | Code as the form of an agent's actions improves success | One agent and its tools, not agents with each other; not evidence for our case |
| [Skill Transfer](https://arxiv.org/abs/2611.18624) (arXiv licence) | Weak models gain little from a strong model's skill until it is adapted | Expect this in Cooperation; test unadapted and `--adapt` |
| [Skill orchestration compiled away](https://arxiv.org/abs/2611.10022) (CC BY) | A completed run turned into a script with parameters: 72 to 81 % fewer tokens, higher reward for three open models | The strongest outside sign for Cooperation; also the closest existing work |

Inside bashy: `bashy skill run` checks the contract and the effect limit and
leaves a signed record, `skill learn` admits only what ran and met its
contract, `--adapt` repairs, `bashy claim` holds a shared resource. Nothing new
is built for the study except the small runner.

Not new, so not claimed: that scripts are cheaper to repeat than prose. What
could be ours is the combination: limit, contract and record travel with the
procedure from one agent to another.

Known against us: our own coding comparison
(`bashsharp/docs/bashsharp-for-agents.md`) found no advantage of Bash# for one
agent working alone.

Pitfalls: a script from another agent is code. It runs in a throwaway folder,
with fixture accounts, no credentials and the smallest limit; the effect limit
is a guard, not a sandbox, and the text must say so.

## Before the dry run

- The way to write a limit must work as the documentation shows it.
- The limit must be checked against every way a script can write.
