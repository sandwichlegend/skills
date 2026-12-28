# Skills

The agent skills I actually use. A personal fork of [mattpocock/skills](https://github.com/mattpocock/skills), plus skills from [tstack](https://github.com/t3dotgg/tstack) and [pstack](https://github.com/cursor/plugins/tree/main/pstack).

## What's different from upstream

- **Curated set.** Only the skills I use from upstream's `engineering` (here `pocock`) and `productivity` buckets ship; the ones I cut are listed in [`.agents/sync.sh`](https://github.com/sandwichlegend/skills/blob/main/.agents/sync.sh). Upstream's `in-progress`, `misc`, and `deprecated` buckets are left out. `resolving-merge-conflicts` stays even though upstream dropped it.
- **Skills from elsewhere.** `tstack` is Theo Browne's [tstack](https://github.com/t3dotgg/tstack), unchanged. `bro` and `unslop` come from Lauren Tan's pstack.
- **Linear tracker.** A Linear issue-tracker template is included. Specs land as Linear **project milestones**, not issues; `/to-tickets` attaches tickets to the milestone.
- **Publishing cruft removed.** No changesets, release workflow, docs site, or npm package. `.claude-plugin/marketplace.json` declares one plugin per bucket so the installer groups skills by category.

The rules behind these changes, and how to sync with upstream, are in [AGENTS.md](./AGENTS.md).

## Variants

This repo uses issue-tracker labels, as upstream does. [skills-no-tags](https://github.com/sandwichlegend/skills-no-tags) is the same set without them. Install one or the other in a project, not both: the skill names are identical.

## Install into a project

From the target repo:

```bash
npx skills@latest add sandwichlegend/skills
```

The picker groups skills under **Pocock**, **Productivity** and **Tstack**; toggling a group selects the whole bucket. To take everything non-interactively:

```bash
npx skills@latest add sandwichlegend/skills --skill '*' --agent claude-code -y
```

Then run `/setup-matt-pocock-skills` once per repo to wire up the issue tracker and docs location.

## Global agent instructions

[`global/AGENTS.md`](./global/AGENTS.md) holds my instructions for every project. On a new machine, clone this repo and run:

```bash
./global/link.sh
```

It symlinks the file into Codex, Claude Code, OpenCode and Gemini, whichever are installed. Edits made through any of them land here, ready to commit.

## Skills

**[Pocock](./skills/pocock/README.md)**: [`code-review`](./skills/pocock/code-review/SKILL.md) · [`codebase-design`](./skills/pocock/codebase-design/SKILL.md) · [`diagnosing-bugs`](./skills/pocock/diagnosing-bugs/SKILL.md) · [`domain-modeling`](./skills/pocock/domain-modeling/SKILL.md) · [`grill-with-docs`](./skills/pocock/grill-with-docs/SKILL.md) · [`improve-codebase-architecture`](./skills/pocock/improve-codebase-architecture/SKILL.md) · [`pr`](./skills/pocock/pr/SKILL.md) · [`prototype`](./skills/pocock/prototype/SKILL.md) · [`research`](./skills/pocock/research/SKILL.md) · [`resolving-merge-conflicts`](./skills/pocock/resolving-merge-conflicts/SKILL.md) · [`retro`](./skills/pocock/retro/SKILL.md) · [`setup-matt-pocock-skills`](./skills/pocock/setup-matt-pocock-skills/SKILL.md) · [`tdd`](./skills/pocock/tdd/SKILL.md) · [`to-spec`](./skills/pocock/to-spec/SKILL.md) · [`to-tickets`](./skills/pocock/to-tickets/SKILL.md) · [`triage`](./skills/pocock/triage/SKILL.md) · [`wayfinder`](./skills/pocock/wayfinder/SKILL.md)

**[Productivity](./skills/productivity/README.md)**: [`bro`](./skills/productivity/bro/SKILL.md) · [`grill-me`](./skills/productivity/grill-me/SKILL.md) · [`grilling`](./skills/productivity/grilling/SKILL.md) · [`unslop`](./skills/productivity/unslop/SKILL.md) · [`writing-for-agents`](./skills/productivity/writing-for-agents/SKILL.md)

**[tstack](./skills/tstack/README.md)**: [`babysit-pr`](./skills/tstack/babysit-pr/SKILL.md) · [`catch-up`](./skills/tstack/catch-up/SKILL.md) · [`council`](./skills/tstack/council/SKILL.md) · [`file-pr`](./skills/tstack/file-pr/SKILL.md) · [`full-send`](./skills/tstack/full-send/SKILL.md) · [`full-stop`](./skills/tstack/full-stop/SKILL.md) · [`leaving-pr-comments`](./skills/tstack/leaving-pr-comments/SKILL.md) · [`modernize`](./skills/tstack/modernize/SKILL.md) · [`sol-loop`](./skills/tstack/sol-loop/SKILL.md) · [`takeover`](./skills/tstack/takeover/SKILL.md)

---

Original work and design by [Matt Pocock](https://www.aihero.dev). The tstack skills are by [Theo Browne](https://github.com/t3dotgg), and `bro` and `unslop` by Lauren Tan. All licensed MIT (see [LICENSE](./LICENSE) and the copies beside those skills).
