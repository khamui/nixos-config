# upstream-file-changed-home-khamui-.claude-skills-ask-matt-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/ask-matt
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/ask-matt/SKILL.md /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/ask-matt/SKILL.md
--- /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/ask-matt/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/ask-matt/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 
 Before stating what a skill does or recommending a step be skipped, read that skill's SKILL.md: the summaries here are for orientation only.
 
-A **flow** is a path through the skills. Most paths run along one **main flow**, and two **on-ramps** merge onto it. Everything else is standalone, or a vocabulary layer that runs underneath.
+A **flow** is a path through the skills. Most paths run along one **main flow**, and three **on-ramps** merge onto it. Everything else is standalone, or a vocabulary layer that runs underneath.
 
 ## The main flow: idea → ship
```
