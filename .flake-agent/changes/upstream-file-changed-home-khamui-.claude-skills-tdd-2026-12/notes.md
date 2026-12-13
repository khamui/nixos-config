# upstream-file-changed-home-khamui-.claude-skills-tdd-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/tdd
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/tdd/SKILL.md /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/tdd/SKILL.md
--- /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/tdd/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/tdd/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -29,6 +29,7 @@
 
 - **Implementation-coupled**: mocks internal collaborators, tests private methods, or verifies through a side channel (querying the database instead of using the interface). The tell: the test breaks when you refactor but behavior hasn't changed.
 - **Tautological**: the assertion recomputes the expected value the way the code does (`expect(add(a, b)).toBe(a + b)`, a snapshot derived by hand the same way, a constant asserted equal to itself), so it passes by construction and can never disagree with the code. Expected values must come from an independent source of truth: a known-good literal, a worked example, the spec.
+- **Mock drift**: a boundary mock returns, raises or writes something the real dependency never would, so the test passes against behaviour that doesn't exist. Take the mock's behaviour from an independent source of truth too: a recorded response, the dependency's docs or types, a contract test.
 - **Horizontal slicing**: writing all tests first, then all implementation. Bulk tests verify _imagined_ behavior: you test the _shape_ of things rather than user-facing behavior, the tests go insensitive to real changes, and you commit to test structure before understanding the implementation. Work in **vertical slices** instead: one test → one implementation → repeat, each test a **tracer bullet** that responds to what the last cycle taught you.
 
 ## Rules of the loop
```
