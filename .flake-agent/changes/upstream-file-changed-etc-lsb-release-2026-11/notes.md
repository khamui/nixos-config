# upstream-file-changed-etc-lsb-release-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/lsb-release
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/pq83rjq3gww7z022jdkcll9zs4w6gv08-etc-lsb-release	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/01kr7aajq66vpyasmldwc6ilvg12fkfr-etc-lsb-release	1970-01-01 01:00:01.000000000 +0100
@@ -1,5 +1,5 @@
-DISTRIB_CODENAME=zokor
-DISTRIB_DESCRIPTION="NixOS 26.11 (Zokor)"
+DISTRIB_CODENAME=axolotl
+DISTRIB_DESCRIPTION="NixOS 27.05 (Axolotl)"
 DISTRIB_ID=nixos
-DISTRIB_RELEASE="26.11"
-LSB_VERSION="26.11 (Zokor)"
+DISTRIB_RELEASE="27.05"
+LSB_VERSION="27.05 (Axolotl)"
```
