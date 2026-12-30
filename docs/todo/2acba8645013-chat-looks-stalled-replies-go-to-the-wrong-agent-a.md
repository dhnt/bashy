---
id: 2acba8645013
kind: task
title: 'Chat looks stalled: replies go to the wrong agent, answers are held back or cut'
seq: 1798146339
status: todo
priority: p0
created: 2026-12-30T18:30:04.441964Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Owner 2026-12-30: fix as p0. Three causes seen in one chat. 1) A reply to a member's update goes to the assistant's seat; the member who waits for it is never told. 2) A chat turn shows its answer only when the agent process has exited; an agent whose own background command still runs keeps the answer hidden and every later message waiting, up to 20 minutes. 3) A long answer is cut to its first sentence. Expected: the waiting member gets the reply; the final answer is shown when it is finished; later messages say what they wait for; the full answer is shown. Repair by Gita: yoke branch s1008/chat-stall, b8417723; contract A-196 to A-201 in bashy.
