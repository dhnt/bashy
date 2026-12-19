---
id: c80b25f40948
kind: story
title: 'S937.3 kb page ''Use an agent framework from bashy'', measured: seated in minutes from the page alone, then a second framework with no bashy change'
seq: 4900
status: todo
priority: p2
labels:
    - kb
reporter: operator
created: 2026-12-19T16:24:41.056477Z
sprint: 937
sprint_id: e22b5c84-fc78-5eea-b89a-176736b08a69
sprint_title: 'CrewAI as a seat-holding agent: any agent framework usable from bashy in minutes (rod, not fish)'
parent: 852d9374d065
---

Requirement: todo 852d9374d065. Depends on S937.1 and S937.2.

Behaviour: one kb page in the bashy defaults (it is for all users), written for another vendor's agent to follow as is: wrap the framework in a Bash# skill-script, add a tool recipe, register the agent, give it bashy tools over MCP, seat it as a deputy, run the seat judge. The CrewAI example is its worked case. Follow the shipped kb guidelines; every step is a command that runs as written.

Verification (the rod proof), on the gate host, no person present:
1. A fresh agent session given only the task and the kb page gets the CrewAI example registered, seated and passing the seat judge. Record wall time and the number of commands that failed on the way; target: minutes, and no probing beyond the page.
2. The same for a second framework chosen by the worker for a different style (Pydantic AI or LangGraph are the candidates; licence checked at the source), following the page alone. `git diff` shows no change under bashy or yoke product code: only a new recipe and example.
3. Repeat step 1 with an agent from a second vendor.
Each place the agent had to guess is fixed in the page, or filed as a todo when the cause is in bashy.

Constraints: no feature work; metered runs stay within the sprint budget and use the cheapest model that passes.
