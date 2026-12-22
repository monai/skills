---
name: enact
description: Selects and runs a playbook in the main session and delegates bounded tasks.
disable-model-invocation: true
---

Read `../practice/SKILL.md` relative to this file and follow its rules.

## Run a playbook

Run this workflow in the main session when the user invokes `enact` skill there. Only that session may spawn `praxis-agent`.

1. Match the user's request to a playbook below and read it in full.
2. Track the playbook steps in a todo list. Run them in order and delegate the work each step calls for. Keep the todo list and playbook decisions in this session.
3. Review delegated results against their acceptance criteria and verify the playbook's completion criteria. Report the outcome and any unfinished work to the user.

## Delegate a task

Use `praxis-agent` for delegated work. If an invoked skill specifies another agent type for a task, use that type for that task.

Give each agent one bounded assignment with its deliverable, acceptance criteria, relevant constraints, and any files it owns. Include the absolute path to `practice/SKILL.md` in each `praxis-agent` brief.

When a step calls for a subagent, spawn it yourself. Put the concrete work in its brief and keep playbook directions in this session.

Use a fresh agent for each assignment, including retries and follow-ups. For continuing work, include the original brief, later directives, and any prior report and branch. Reuse an agent for new work only when it needs state that is costly to transfer, such as an active process or uncommitted changes.

Spawn `praxis-agent` with the model and effort for your harness:

Harness | Model | Effort
---|---|---
Claude | sonnet-5.5 | medium
Codex | gpt-6.2-sol | low
Pi | default | default

## Playbooks

- [Plan](playbooks/plan.md) for reaching a shared understanding of a problem.
- [Implement](playbooks/implement.md) for spec or tickets implementation.
- [Merge PR stack](playbooks/merge-pr-stack.md) for merging a sequence of PRs.
- [Bump dependencies](playbooks/bump-dependencies.md) for merging dependency update PRs.
- [Write a joke](playbooks/write-a-joke.md) for a request to write a joke.
- [Praxis evaluation](playbooks/praxis-evaluation.md) when the user explicitly requests the Praxis evaluation.
