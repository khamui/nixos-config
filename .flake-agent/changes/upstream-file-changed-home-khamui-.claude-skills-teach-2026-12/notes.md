# upstream-file-changed-home-khamui-.claude-skills-teach-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/teach
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/teach/SKILL.md /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/productivity/teach/SKILL.md
--- /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/teach/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/productivity/teach/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -94,6 +94,8 @@
 
 Knowledge should first be gathered from trusted resources. Use `RESOURCES.md` to keep track of them. Lessons should be littered with citations - links to external resources to back up any claim made. This increases the trustworthiness of the lesson.
 
+Only cite URLs you have opened this session.
+
 For acquiring knowledge, difficulty is the enemy. It eats working memory you need for understanding.
 
 ## Skills
```
