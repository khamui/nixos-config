# upstream-file-changed-home-khamui-.claude-skills-implement-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/implement
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/implement/SKILL.md /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/implement/SKILL.md
--- /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/implement/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/implement/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -14,4 +14,4 @@
 
 Once done, commit your work to the current branch.
 
-Then call the Skill tool with "code-review" to review the work. Commit any fixes on top.
+Then call the Skill tool with "code-review" to review all commits made in this session. Commit any fixes on top.
```
