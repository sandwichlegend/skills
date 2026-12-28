# Upstream sync

Pull `mattpocock/skills` changes into this fork while keeping its **deviations** (see [AGENTS.md](../AGENTS.md)).

1. On a new branch, run `.agents/sync.sh`. It lists the upstream commits, merges them, applies upstream's `engineering/` edits to `pocock/`, drops everything upstream ships outside `engineering/` and `productivity/` plus the skills in its `cut` list, and prints the conflicts.
2. Resolve the conflicts. Move new skills it leaves under `skills/engineering/` to `skills/pocock/`. When an upstream rewording collides with a deviation, keep the deviation and apply the rewording around it.
3. Read `git diff --cached HEAD` in full, since text can merge cleanly and still break a deviation. Check that:
   - Every step that publishes, reads or closes a spec handles the Linear milestone case, and `issue-tracker-linear.md` has any operation the GitHub template gained.
   - Skills upstream deletes but this fork still ships (`resolving-merge-conflicts`) survive.
   - No shipped skill calls one in the `cut` list.
4. Update the four registrations (AGENTS.md, Layout) for skills upstream added, moved or removed.
5. Commit as `Sync skills with upstream mattpocock/skills through <sha>`.
6. Land it with a **merge commit**, never squash or rebase. Git finds the next sync's starting point from that merge.
7. Merge the result into [skills-no-tags](https://github.com/sandwichlegend/skills-no-tags), following its own `.agents/upstream-sync.md`.
