# upstream-file-changed-home-khamui-.claude-skills-implement-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/implement
Run: agent/update-2026-12-06 (2026-12-06), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/implement/SKILL.md /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/implement/SKILL.md
--- /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/implement/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/implement/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -6,12 +6,12 @@
 
 Implement the work described by the user in the spec or tickets.
 
-If the user passes a ticket reference, fetch it from the issue tracker and state its title before starting. If the reference is ambiguous, ask.
+If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.
 
 Call the Skill tool with "tdd" where possible, at pre-agreed seams.
 
 Run typechecking regularly, single test files regularly, and the full test suite once at the end.
 
-Once done, call the Skill tool with "code-review" to review the work.
+Once done, commit your work to the current branch.
 
-Commit your work to the current branch.
+Then call the Skill tool with "code-review" to review the work. Commit any fixes on top.
```
