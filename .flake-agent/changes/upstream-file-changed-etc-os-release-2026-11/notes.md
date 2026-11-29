# upstream-file-changed-etc-os-release-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/os-release
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/lncii28zlsk8dg9xc9hijmxslb0sw48s-etc-os-release	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/0kddk7xkbib6z7pcq7nyaidm1jcr03gn-etc-os-release	1970-01-01 01:00:01.000000000 +0100
@@ -1,17 +1,17 @@
 ANSI_COLOR="0;38;2;126;186;228"
 BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
-BUILD_ID="26.11.20261121.2786a2a"
-CPE_NAME="cpe:/o:nixos:nixos:26.11"
+BUILD_ID="27.05.20261127.78cc855"
+CPE_NAME="cpe:/o:nixos:nixos:27.05"
 DEFAULT_HOSTNAME=nixos
 DOCUMENTATION_URL="https://nixos.org/learn.html"
 HOME_URL="https://nixos.org/"
 ID=nixos
 LOGO="nix-snowflake"
 NAME=NixOS
-PRETTY_NAME="NixOS 26.11 (Zokor)"
+PRETTY_NAME="NixOS 27.05 (Axolotl)"
 SUPPORT_URL="https://nixos.org/community.html"
 VENDOR_NAME=NixOS
 VENDOR_URL="https://nixos.org/"
-VERSION="26.11 (Zokor)"
-VERSION_CODENAME=zokor
-VERSION_ID="26.11"
+VERSION="27.05 (Axolotl)"
+VERSION_CODENAME=axolotl
+VERSION_ID="27.05"
```
