# upstream-file-changed-home-khamui-.claude-skills-to-tickets-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/to-tickets
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/1lmhv7cv74dlgcxz7bd96gwwg6gn1srs-source/skills/engineering/to-tickets/SKILL.md /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/to-tickets/SKILL.md
--- /nix/store/1lmhv7cv74dlgcxz7bd96gwwg6gn1srs-source/skills/engineering/to-tickets/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/to-tickets/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -83,9 +83,9 @@
 
 <issue-template>
 
-## Parent
+## Parent (optional)
 
-A reference to the parent issue on the tracker (if the source was an existing issue, otherwise omit this section).
+The parent issue's title followed by its reference on the tracker.
 
 ## What to build
```
