---
id: 1953ab96a33d
kind: task
title: bashy agent add and model add write under $HOME/.config/bashy, ignoring XDG_CONFIG_HOME and BASHY_AGENTS_PATH/BASHY_MODELS_PATH (tool add honors XDG_CONFIG_HOME)
seq: 579
status: todo
priority: p3
created: 2026-12-19T20:20:11.9783Z
---

Found in Sprint 937 S937.1 isolation checks on the gate lane (candidate bashy at 098c3dc4). With HOME=H, XDG_CONFIG_HOME=X (fresh), BASHY_AGENTS_PATH=X/bashy/agents, BASHY_MODELS_PATH=X/bashy/models: 'bashy model add crew-fake ...' and 'bashy agent add crew --tool crewai --model crew-fake' wrote H/.config/bashy/models/crew-fake.yaml and H/.config/bashy/agents/crew.yaml; 'bashy tool add' wrote under X. 'bashy commands add' ignores XDG_CONFIG_HOME too (honors BASHY_COMMANDS_DIR). Effect: a test that isolates only XDG_CONFIG_HOME silently writes into the caller's real registry. Workaround used in examples/crewai-crew/dag.md: fresh HOME. Fix: one config-root resolution for all stores.
