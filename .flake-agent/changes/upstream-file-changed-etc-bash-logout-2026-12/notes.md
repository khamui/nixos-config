# upstream-file-changed-etc-bash-logout-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/bash_logout
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/d37x0xxyx760dc9kcvp7g2d3v8a209rj-etc-bash_logout	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/690yssngb0vy22l95n55hczy63c291q9-etc-bash_logout	1970-01-01 01:00:01.000000000 +0100
@@ -1,7 +1,7 @@
 # /etc/bash_logout: DO NOT EDIT -- this file has been generated automatically.
 
 # Only execute this file once per shell.
-if [ -n "$__ETC_BASHLOGOUT_SOURCED" ] || [ -n "$NOSYSBASHLOGOUT" ]; then return; fi
+if [ -n "${__ETC_BASHLOGOUT_SOURCED-}" ] || [ -n "${NOSYSBASHLOGOUT-}" ]; then return; fi
 __ETC_BASHLOGOUT_SOURCED=1
 
 printf '\e]0;\a'
```
