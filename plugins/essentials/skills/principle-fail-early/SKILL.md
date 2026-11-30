---
name: principle-fail-early
description: "Fail Early limits defensive code to required failure cases."
disable-model-invocation: true
---

# Fail Early

Implement the happy path and explicitly required failure cases.

Before adding a guard, fallback, retry, or recovery path, name the requirement or contract that calls for it. If none does, leave it out.

Let unexpected errors propagate. Speculative branches make code harder to follow. A fallback can hide the error that exposes the bug.

See [Boundary Discipline](../principle-boundary-discipline/SKILL.md) for input validation and [Fix Root Causes](../principle-fix-root-causes/SKILL.md) for invalid internal state.
