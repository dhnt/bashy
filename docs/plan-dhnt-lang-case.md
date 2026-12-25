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

## Four demonstrations

| Demonstration | What happens | What is counted |
|---|---|---|
| Supervision | A manager hands over work with a limit; one step goes beyond it | Was the step stopped; how soon did the manager know |
| Coordination | Two agents share one resource and overlapping work | Work done twice, work lost |
| Collaboration | The result of one agent is the input of the next | Accepted the first time; repairs needed |
| Cooperation | A strong agent writes the procedure once; cheaper models repeat it on new inputs | Success; all tokens, the writing included; after how many repeats it pays |

Three arms, with the same tools, facts, permissions and models:

1. a message in English;
2. the same procedure written out in English, step by step;
3. the same procedure as a skill-script.

Arm 2 is the fair rival: a gain over arm 1 alone only shows that a written
procedure helps. If the tools that enforce a limit are open to one arm, they
are open to all.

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
