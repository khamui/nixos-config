# upstream-file-changed-etc-profile-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/profile
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/xhpwxhdjd3khijlyfsbm14nw349krabb-etc-profile	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/8j4avhj0jwm9c5xk2lhy0irzwswinh4v-etc-profile	1970-01-01 01:00:01.000000000 +0100
@@ -2,14 +2,14 @@
 # This file is read for login shells.
 
 # Only execute this file once per shell.
-if [ -n "$__ETC_PROFILE_SOURCED" ]; then return; fi
+if [ -n "${__ETC_PROFILE_SOURCED-}" ]; then return; fi
 __ETC_PROFILE_SOURCED=1
 
 # Prevent this file from being sourced by interactive non-login child shells.
 export __ETC_PROFILE_DONE=1
 
-if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
-    . /nix/store/lw46xxd9hi4ic98zyb23475v9biyq9cb-set-environment
+if [ -z "${__NIXOS_SET_ENVIRONMENT_DONE-}" ]; then
+    . /nix/store/8l7989zsdjzm3whkp2cgnmx0hjf7kil5-set-environment
 fi
 
 
@@ -21,6 +21,6 @@
     . /etc/profile.local
 fi
 
-if [ -n "${BASH_VERSION:-}" ]; then
+if [ -n "${BASH_VERSION-}" ]; then
     . /etc/bashrc
 fi
```
