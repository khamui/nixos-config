# upstream-file-changed-home-khamui-.claude-skills-teach-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/teach
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
Only in /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/teach: GLOSSARY-FORMAT.md
diff -ru /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/teach/LEARNING-RECORD-FORMAT.md /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/teach/LEARNING-RECORD-FORMAT.md
--- /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/teach/LEARNING-RECORD-FORMAT.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/productivity/teach/LEARNING-RECORD-FORMAT.md	1970-01-01 01:00:01.000000000 +0100
@@ -38,7 +38,6 @@
 ### What does _not_ qualify
 
 - Material that was merely covered. Coverage is not learning. Wait for evidence.
-- Anything already captured tersely in [[GLOSSARY.md]] as a term definition. Don't duplicate.
 - Session-by-session activity logs. Learning records are not a journal: they are decision-grade insights.
 
 ## Supersession
```
