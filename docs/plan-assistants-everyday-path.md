# Plan: the everyday path works from the person's own AI assistant

Sprint 1010 (uuid `58ccd4b6-b2a6-5b84-b74c-de564c814745`). Manager: Quill. The owner asked for it on 30 December 2026.

**Goal.** In Claude Duet, ChatGPT dots, Gemini Spark or Muse a person asks "What needs me?", answers it, sees who works on a sprint, starts work, looks at the change and says "ok, merge". The path is the same in each assistant.

**What exists.** The gateway, the approval requests, the sprint and todo commands and the pages on dhnt.io. Nothing new is built beside them.

| Part | Card | Who |
|---|---|---|
| What needs me: the live page answers, with a link; every refusal names the next step | d6540bde1b51, b097adf6f7f2 | Quill |
| Answer: the assistant proposes, the person confirms while signed in | 082b2374558c | Quill, design first |
| Actions are recorded under the person and their assistant; a sprint can be started | 840f8f3eab1c | Mira |
| Look at a change: four git commands, reading only | 86931cb81aad | Idris |
| One scripted run of the whole path | 4242d0e4fc7a | Quill, last |

**Rule that never moves.** An agent cannot grant itself anything. The person confirms while signed in, or it is not an answer.

**Acceptance.** The scripted path passes with a stand-in assistant; the judges of the touched surfaces pass; another vendor reviewed each part, with one security review over all. A live run in each assistant follows with the owner's yes.

**Not now.** New views per vendor, a phone app, store pages.
