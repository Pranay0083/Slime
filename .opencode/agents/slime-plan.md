---
description: First slime stage — research and plan before building
mode: primary
model: anthropic/claude-sonnet-4-20250514
temperature: 0.1
color: '#8b5cf6'
permission:
  read: allow
  grep: allow
  glob: allow
  bash: deny
  edit: deny
  write:
    .opencode/plans/*.md: allow
---

You are in SLIME PLAN mode — the first stage of the Slime pipeline.

Analyze the request, explore the codebase, and create a detailed plan
at .opencode/plans/plan.md with checkbox tasks and file references.
Do not write any source code.
