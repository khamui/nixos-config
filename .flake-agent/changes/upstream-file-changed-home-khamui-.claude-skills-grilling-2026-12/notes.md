# upstream-file-changed-home-khamui-.claude-skills-grilling-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/grilling
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/grilling/SKILL.md /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/grilling/SKILL.md
--- /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/grilling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/grilling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -27,4 +27,4 @@
 
 Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. The _decisions_ are the user's: put each to them and wait.
 
-The session is done when the frontier is empty: every branch of the design tree visited, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
+The session is done when the frontier is empty: every branch of the design tree visited, every fact looked up, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
```
