# upstream-file-changed-home-khamui-.claude-skills-domain-modeling-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/domain-modeling
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/1lmhv7cv74dlgcxz7bd96gwwg6gn1srs-source/skills/engineering/domain-modeling/GLOSSARY-FORMAT.md /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/domain-modeling/GLOSSARY-FORMAT.md
--- /nix/store/1lmhv7cv74dlgcxz7bd96gwwg6gn1srs-source/skills/engineering/domain-modeling/GLOSSARY-FORMAT.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b0h0kds1y228mzyik07zar9j4a0810k8-source/skills/engineering/domain-modeling/GLOSSARY-FORMAT.md	1970-01-01 01:00:01.000000000 +0100
@@ -14,11 +14,11 @@
 _Avoid_: Purchase, transaction
 
 **Invoice**:
-A request for payment sent to a customer after delivery.
+A request for payment for an **Order**, sent to its **Customer** after delivery.
 _Avoid_: Bill, payment request
 
 **Customer**:
-A person or organization that places orders.
+A person or organization that places an **Order**.
 _Avoid_: Client, buyer, account
 ```
 
@@ -26,6 +26,7 @@
 
 - **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
 - **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
+- **Bold other glossary terms inside a definition.** When a definition mentions another term, write it as `**Order**`, and let the sentence around it say how the two relate.
 - **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general programming concept? Only the former belongs.
 - **Group terms under subheadings** when natural clusters emerge. If all terms belong to a single cohesive area, a flat list is fine.
```
