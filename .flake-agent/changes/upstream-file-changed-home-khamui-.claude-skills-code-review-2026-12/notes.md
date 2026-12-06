# upstream-file-changed-home-khamui-.claude-skills-code-review-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/code-review
Run: agent/update-2026-12-06 (2026-12-06), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/code-review/SKILL.md /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/code-review/SKILL.md
--- /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/code-review/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/code-review/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 description: "Review the changes since a fixed point (commit, branch, tag, or merge-base) along two axes: Standards (does the code follow this repo's documented coding standards?) and Spec (does the code match what the originating issue/spec asked for?). Runs both reviews in parallel sub-agents and reports them side by side. Use when the user wants to review a branch, a PR, work-in-progress changes, or asks to \"review since X\"."
 ---
 
-Two-axis review of the diff between `HEAD` and a fixed point the user supplies:
+Two-axis review of the changes since a fixed point the user supplies:
 
 - **Standards**: does the code conform to this repo's documented coding standards?
 - **Spec**: does the code faithfully implement the originating issue / spec?
@@ -18,7 +18,7 @@
 
 Whatever the user said is the fixed point (a commit SHA, branch name, tag, `main`, `HEAD~5`, etc.). If they didn't specify one, ask for it.
 
-Capture the diff command once: `git diff <fixed-point>...HEAD` (three-dot, so the comparison is against the merge-base). Also note the list of commits via `git log <fixed-point>..HEAD --oneline`.
+The diff is `git diff --merge-base <fixed-point>` plus the untracked files (`git ls-files --others --exclude-standard`). List the commits with `git log <fixed-point>..HEAD --oneline`.
 
 Before going further, confirm the fixed point resolves (`git rev-parse <fixed-point>`) and the diff is non-empty. A bad ref or empty diff should fail here, not inside two parallel sub-agents.
 
@@ -61,13 +61,13 @@
 
 **Standards sub-agent prompt** should include:
 
-- The full diff command and commit list.
+- Both diff commands and the commit list.
 - The list of standards-source files you found in step 3, **plus the smell baseline from step 3** pasted in full (the sub-agent has no other access to it).
 - The brief: "Report, per file/hunk where relevant, (a) every place the diff violates a documented standard: cite the standard (file + the rule); and (b) any baseline smell you spot: name it and quote the hunk. Distinguish hard violations from judgement calls: documented-standard breaches can be hard, but baseline smells are always judgement calls, and a documented repo standard overrides the baseline. Skip anything tooling enforces. Under 400 words."
 
 **Spec sub-agent prompt** should include:
 
-- The diff command and commit list.
+- Both diff commands and the commit list.
 - The path or fetched contents of the spec.
 - The brief: "Report: (a) requirements the spec asked for that are missing or partial; (b) behaviour in the diff that wasn't asked for (scope creep); (c) requirements that look implemented but where the implementation looks wrong. Quote the spec line for each finding. Under 400 words."
```
