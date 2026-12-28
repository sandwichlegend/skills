# Productivity

General workflow tools, not code-specific.

## User-invoked

Reachable only when you type them (Claude Code: `disable-model-invocation: true`; Codex: `policy.allow_implicit_invocation: false` in `agents/openai.yaml`).

- **[grill-me](./grill-me/SKILL.md)**: Get relentlessly interviewed about a plan or design until every branch of the design tree is resolved.
- **[bro](./bro/SKILL.md)**: Restate the last message in plain language, with no jargon.
- **[unslop](./unslop/SKILL.md)**: Cut AI tells from any writing.

## Model-invoked

Model- or user-reachable (rich trigger phrasing so the model can reach for them).

- **[grilling](./grilling/SKILL.md)**: Interview the user relentlessly about a plan, decision, or idea until every branch of the design tree is resolved.
- **[writing-for-agents](./writing-for-agents/SKILL.md)**: Writing documents for agents: skills, AGENTS.md/CLAUDE.md, and any doc an agent reaches by a pointer.

`bro` and `unslop` come from [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan, by way of [p3stack](https://github.com/sandwichlegend/p3stack).
