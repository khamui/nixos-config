# upstream-file-changed-home-khamui-.claude-skills-grilling-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/grilling
Run: agent/update-2026-12-06 (2026-12-06), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/productivity/grilling/SKILL.md /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/grilling/SKILL.md
--- /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/productivity/grilling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/productivity/grilling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -25,6 +25,6 @@
 
 Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.
 
-Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. Don't block on it: a running exploration is an unsettled prerequisite, so only the questions downstream of it wait for the sub-agent to report; ask the rest of the frontier now. The _decisions_ are the user's: put each to them and wait.
+Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. The _decisions_ are the user's: put each to them and wait.
 
 The session is done when the frontier is empty: every branch of the design tree visited, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
```
