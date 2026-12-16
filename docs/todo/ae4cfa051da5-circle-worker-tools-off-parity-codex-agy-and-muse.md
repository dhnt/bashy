---
id: ae4cfa051da5
kind: bug
title: 'Circle worker tools-off parity: codex, agy and muse have no proven complete tools-off profile, so a subscription lease refuses them'
seq: 4602
status: todo
priority: p1
labels:
    - remote-worker
reporter: instance/02652f27-d034-46fd-858a-dec8daf24a57
created: 2026-12-16T02:24:03.813691Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
parent: 41840344ad57
depth: 1
---

Gap from 41840344ad57 design v3/v4. The trusted vendor process must run with every built-in action off (shell, file edit/patch, web, browser, computer use, apps, plugins) and only the bashy task-tools MCP server. Needs a versioned, documented, complete tools-off profile per vendor in the tool asset, proven by probing all action classes; refuse on an unknown version or effective tool set. State 12-16 (local --help only, no live calls): claude documents --tools "" plus --strict-mcp-config (candidate); codex has --disable shell_tool, but apply_patch, web search, browser/computer use and apps are not shown off; agy and muse: no documented mode known. Live acceptance of 41840344 requires codex (steward), so the codex profile is on its critical path.
