# upstream-file-changed-home-khamui-.claude-skills-wayfinder-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/wayfinder
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/wayfinder/SKILL.md /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/wayfinder/SKILL.md
--- /nix/store/arysrpdx3xr3nl5sm34zqawmqvh81hn4-source/skills/engineering/wayfinder/SKILL.md	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/wayfinder/SKILL.md	1970-01-01 01:00:01.000000000 +0100
@@ -122,7 +122,7 @@
 1. Load the **map**: the low-res view, not every ticket body.
 2. Choose the ticket. If the user named one, use it. Otherwise take the first frontier ticket in order. **Claim it**: assign it to yourself before any work.
 3. Resolve it as the type its `wayfinder:<type>` label names (see [Ticket Types](#ticket-types)). Read the label, not just the body: the body never states the type. **Zoom as needed**: fetch the full body of any related or closed ticket on demand; call the Skill tool for whichever skills the `## Notes` block names. If in doubt, call the Skill tool twice, for "grilling" and "domain-modeling".
-4. Record the resolution: post the answer as a **resolution comment**, **close** the issue, and **append a context pointer** to the map's Decisions-so-far.
+4. Record the resolution: post the answer as a **resolution comment**, **close** the issue, and **add a context pointer** under the map's `## Decisions so far` heading.
 5. Add newly-surfaced tickets (create-then-wire); graduate any fog the answer has made specifiable, clearing each graduated patch from **Not yet specified** so it lives only as its new ticket. If the answer reveals that a ticket (this one or another) sits beyond the destination, **rule it out of scope** rather than resolving it on the route. If the decision invalidates other parts of the map, update or delete those tickets.
 
 The user may run unblocked tickets in parallel, so expect other sessions to be editing the tracker concurrently.
```
