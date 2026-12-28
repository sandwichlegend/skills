# AGENTS.md

A personal fork of [mattpocock/skills](https://github.com/mattpocock/skills) (git remote `upstream`). It tracks upstream except for the **deviations** below; hold every skill edit to them.

## Layout

Three buckets ship:

- `skills/pocock/`: code work. This is upstream's `skills/engineering/`, renamed.
- `skills/productivity/`: non-code workflow. Upstream's, plus `bro` and `unslop` from [p3stack](https://github.com/sandwichlegend/p3stack).
- `skills/tstack/`: copied unchanged from [t3dotgg/tstack](https://github.com/t3dotgg/tstack); its README records the commit. Keep local edits out of it, since updates replace the folder.

Upstream skills left out are in the `cut` list in [`.agents/sync.sh`](https://github.com/sandwichlegend/skills/blob/main/.agents/sync.sh). Upstream's other buckets, `docs/`, changesets, release workflow and package manifests stay out.

`global/AGENTS.md` is the user's personal instructions for every project, symlinked into each agent's config by `global/link.sh`. It is not about this repo.

Adding, moving or removing a skill touches four registrations:

- `.claude-plugin/marketplace.json`: one plugin per bucket, whose name is the category header `npx skills add` shows. Keep the repo free of a root `plugin.json`: the skills CLI lets its grouping override the marketplace's, collapsing every skill into one group.
- The bucket `README.md`, under **User-invoked** (`disable-model-invocation: true`) or **Model-invoked**.
- The top-level `README.md` skill list.
- A `.claude/skills/<name>` symlink into the bucket.

When removing a skill upstream still ships, also add it to `cut`, so the next sync leaves it out.

Done when `claude plugin validate .` passes and `npx skills@latest add . --list` shows every skill under its bucket's group.

## Labels

Labels follow upstream: the triage roles in `triage-labels.md` and the `wayfinder:` types. The label-free variant is [skills-no-tags](https://github.com/sandwichlegend/skills-no-tags), which merges from this repo; keep label removal there.

## Specs are Linear milestones

On Linear a spec is a project **milestone** and its tickets are issues attached to it; on other trackers a spec is an issue. Every skill step that publishes, reads or closes a spec handles the milestone case. The Linear mechanics live in `skills/pocock/setup-matt-pocock-skills/issue-tracker-linear.md`.

## Upstream sync

When pulling `mattpocock/skills` or `t3dotgg/tstack` changes into this fork, follow [.agents/upstream-sync.md](.agents/upstream-sync.md).
