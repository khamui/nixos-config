# upstream-file-changed-home-khamui-.claude-skills-domain-modeling-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/domain-modeling
Run: agent/update-2026-12-27 (2026-12-27), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/domain-modeling/SKILL.md /nix/store/3laj76427miwxldv0dk70cw60hjw7fn1-source/skills/engineering/domain-modeling/SKILL.md
--- /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/domain-modeling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/3laj76427miwxldv0dk70cw60hjw7fn1-source/skills/engineering/domain-modeling/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -49,6 +49,10 @@
 
 When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."
 
+### Qualify generic nouns
+
+When a generic noun (action, event, status, type) would mean two things in one context, **qualify** it with the concept that owns it: **Message Action**, not **Action**. Across contexts, leave it bare: the context already **qualifies** it.
+
 ### Discuss concrete scenarios
 
 When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.
```
