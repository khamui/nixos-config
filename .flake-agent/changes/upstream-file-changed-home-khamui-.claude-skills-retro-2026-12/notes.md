# upstream-file-changed-home-khamui-.claude-skills-retro-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/retro
Run: agent/update-2026-12-06 (2026-12-06), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/retro/SKILL.md /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/retro/SKILL.md
--- /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/retro/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/retro/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -8,7 +8,7 @@
 
 ## Steps
 
-1. Call the Skill tool with `writing-for-agents` for the writing style guide.
+1. Call the Skill tool with `writing-for-agents` for the style guide to steering files.
 
 2. Read the primary sources for the session the user specifies. This may mean searching through session logs on this machine. If the user doesn't specify a session, default to the current one.
```
