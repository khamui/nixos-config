# upstream-file-changed-home-khamui-.claude-skills-setup-matt-pocock-sk-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/setup-matt-pocock-skills
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/setup-matt-pocock-skills/issue-tracker-gitlab.md /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/setup-matt-pocock-skills/issue-tracker-gitlab.md
--- /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/setup-matt-pocock-skills/issue-tracker-gitlab.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/setup-matt-pocock-skills/issue-tracker-gitlab.md	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 - **Comment on an issue**: `glab issue note <number> --message "..."`. GitLab calls comments "notes".
 - **Apply / remove labels**: `glab issue update <number> --label "..."` / `--unlabel "..."`. Multiple labels can be comma-separated or by repeating the flag.
 - **Close**: `glab issue close <number>`. `glab issue close` does not accept a closing comment, so post the explanation first with `glab issue note <number> --message "..."`, then close.
-- **Merge requests**: GitLab calls PRs "merge requests". Use `glab mr create`, `glab mr view`, `glab mr note`, etc., the same shape as `gh pr ...` with `mr` in place of `pr` and `note`/`--message` in place of `comment`/`--body`.
+- **Merge requests**: GitLab calls PRs "merge requests". Use `glab mr create`, `glab mr view`, `glab mr note create`, etc.: `gh pr ...` with `mr` in place of `pr`, and `note create --message` in place of `comment --body`.
 
 Infer the repo from `git remote -v`; `glab` does this automatically when run inside a clone.
 
@@ -22,7 +22,7 @@
 
 - **Read an MR**: `glab mr view <number> --comments` and `glab mr diff <number>` for the diff.
 - **List external MRs for triage**: `glab mr list -O json`, then keep only MRs whose author is not a project member/owner (a contributor's MR, not a maintainer's in-flight work).
-- **Comment / label / close**: `glab mr note`, `glab mr update --label`/`--unlabel`, `glab mr close`.
+- **Comment / label / close**: `glab mr note create`, `glab mr update --label`/`--unlabel`, `glab mr close`.
 
 Unlike GitHub, GitLab numbers issues and MRs separately, so `#42` is unambiguous once you know which surface the maintainer means.
 
diff -ru /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/setup-matt-pocock-skills/SKILL.md /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/setup-matt-pocock-skills/SKILL.md
--- /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/setup-matt-pocock-skills/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/setup-matt-pocock-skills/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -22,7 +22,7 @@
 
 - `git remote -v` and `.git/config`: is this a GitHub repo? Which one?
 - `AGENTS.md` and `CLAUDE.md` at the repo root: does either exist? Is there already an `## Agent skills` section in either?
-- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the repo root, and the legacy `CONTEXT.md` / `CONTEXT-MAP.md`. If a legacy file exists, offer to `git mv` it to its `GLOSSARY` name and rewrite those names in `docs/agents/domain.md`.
+- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the repo root, and the legacy `CONTEXT.md` / `CONTEXT-MAP.md`. If a legacy file exists and is a glossary of domain terms (not, say, the agent context file `CLAUDE.md` links to), offer to `git mv` it to its `GLOSSARY` name and rewrite those names in `docs/agents/domain.md`.
 - `docs/adr/` and any `src/*/docs/adr/` directories
 - `docs/agents/`: does this skill's prior output already exist?
 - `.scratch/`: a sign that a local-markdown issue tracker convention is already in use
```
