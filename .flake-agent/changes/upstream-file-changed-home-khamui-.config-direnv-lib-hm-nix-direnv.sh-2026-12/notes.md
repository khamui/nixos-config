# upstream-file-changed-home-khamui-.config-direnv-lib-hm-nix-direnv.sh-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.config/direnv/lib/hm-nix-direnv.sh
Run: agent/update-2026-12-27 (2026-12-27), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/dxapnyk2j555prw01i0yq3y2z5wak8xv-nix-direnv-3.2.0/share/nix-direnv/direnvrc	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/v88wrxk5mjnnma64y2dvx74ixkcy5mad-nix-direnv-4.0.0/share/nix-direnv/direnvrc	1970-01-01 01:00:01.000000000 +0100
@@ -3,19 +3,19 @@
 
 
 # begin prologue inserted by resholve
-NIX_DIRENV_FALLBACK_NIX=${NIX_DIRENV_FALLBACK_NIX:-/nix/store/kal0s264l5v7l7x7hzvf5261gd343slg-nix-2.35.6/bin/nix}
+NIX_DIRENV_FALLBACK_NIX=${NIX_DIRENV_FALLBACK_NIX:-/nix/store/hkchw0mhg9ijgjmdpwbbagbxk9ymfgmp-nix-2.35.6+1/bin/nix}
 
 # end prologue inserted by resholve
-NIX_DIRENV_VERSION=3.2.0
+NIX_DIRENV_VERSION=4.0.0
 
 # min required versions
 BASH_MIN_VERSION=4.4
 DIRENV_MIN_VERSION=2.21.3
 
-_NIX_DIRENV_LOG_PREFIX="nix-direnv: "
+_NIX_DIRENV_LOG_PREFIX="nix-direnv"
 
 _nix_direnv_info() {
-  log_status "${_NIX_DIRENV_LOG_PREFIX}$*"
+  log_status "${_NIX_DIRENV_LOG_PREFIX}: $*"
 }
 
 _nix_direnv_warning() {
@@ -29,7 +29,7 @@
   fi
 
   printf "%b" "$color_warning"
-  log_status "${_NIX_DIRENV_LOG_PREFIX}${msg}"
+  log_status "${_NIX_DIRENV_LOG_PREFIX}: ${msg}"
   printf "%b" "$color_normal"
 }
 
@@ -38,14 +38,14 @@
 _nix_direnv_nix=""
 
 _nix() {
-  ${_nix_direnv_nix} --no-warn-dirty --extra-experimental-features "nix-command flakes" "$@"
+  ${_nix_direnv_nix} --verbose --no-warn-dirty --extra-experimental-features "nix-command flakes" "$@"
 }
 
 _require_version() {
   local cmd=$1 raw_version=$2 version=${2%%[^0-9.]*} required=$3
-  if ! printf "%s\n" "$required" "$version" | LC_ALL=C /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/sort -c -V 2>/dev/null; then
+  if ! printf "%s\n" "$required" "$version" | LC_ALL=C /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/sort -c -V 2>/dev/null; then
     _nix_direnv_error \
-      "minimum required $(/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/basename "$cmd") version is $required (installed: $raw_version)"
+      "minimum required $(/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/basename "$cmd") version is $required (installed: $raw_version)"
     return 1
   fi
 }
@@ -62,7 +62,7 @@
 }
 
 _nix_direnv_reload_script() {
-  /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/cat <<-EOF
+  /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cat <<-EOF
 #!/usr/bin/env bash
 set -e
 if [[ ! -d "$PWD" ]]; then
@@ -89,22 +89,22 @@
     fi
   fi
 
-  tmp=$(/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/mktemp "${layout_dir}/bin/.nix-direnv-reload.XXXXXX") || return
+  tmp=$(/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/mktemp "${layout_dir}/bin/.nix-direnv-reload.XXXXXX") || return
 
   # Write to a temporary file first so the existing helper stays usable if
   # writing the new script or marking it executable fails.
   if ! printf "%s\n" "$desired" >"$tmp"; then
-    /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -f "$tmp"
+    /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -f "$tmp"
     return 1
   fi
 
-  if ! /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/chmod +x "$tmp"; then
-    /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -f "$tmp"
+  if ! /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/chmod 755 "$tmp"; then
+    /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -f "$tmp"
     return 1
   fi
 
-  if ! /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/mv -f "$tmp" "$reload"; then
-    /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -f "$tmp"
+  if ! /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/mv -f "$tmp" "$reload"; then
+    /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -f "$tmp"
     return 1
   fi
 }
@@ -141,7 +141,7 @@
   layout_dir=$(direnv_layout_dir)
 
   if [[ ! -d "$layout_dir/bin" ]]; then
-    /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/mkdir -p "$layout_dir/bin"
+    /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/mkdir -p "$layout_dir/bin"
   fi
   if ! _nix_direnv_install_reload "$layout_dir"; then
     return 1
@@ -191,7 +191,7 @@
   # Instead - just remove it immediately.
   # Use recursive & force as it may not be empty.
   if [[ -n ${NIX_BUILD_TOP+x} && $NIX_BUILD_TOP == */nix-shell.* && -d $NIX_BUILD_TOP ]]; then
-    /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -rf "$NIX_BUILD_TOP"
+    /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -rf "$NIX_BUILD_TOP"
   fi
 
   for key in "${!values_to_restore[@]}"; do
@@ -216,22 +216,27 @@
   _nix build --out-link "$symlink" "$storepath"
 }
 
-_nix_refresh_gcroots() {
-  # Use touch to update all symlinks' timestamps to prevent nh
-  # from garbage collecting the frequently used direnv environment.
-  local layout_dir
-  layout_dir=$(direnv_layout_dir)
+_nix_root_flake_inputs() {
+  local dir=$1 archive=$2 path
+  # Use the store paths as keys so repeated inputs are passed to Nix only once.
+  local -A inputs=()
+  while [[ $archive =~ /nix/store/[^\"]+ ]]; do
+    path=${BASH_REMATCH[0]}
+    inputs["$path"]=1
+    archive=${archive#*"$path"}
+  done
 
-  if ! /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/touch -h "${layout_dir}"/flake-profile-* "${layout_dir}"/flake-inputs/* "${layout_dir}"/nix-profile-* 2>/dev/null; then
-    _nix_direnv_warning "could not refresh gcroots; layout directory may be read-only"
+  # Let Nix create source, source-1, ... instead of starting one process per input.
+  if [[ ${#inputs[@]} -gt 0 ]]; then
+    _nix build --out-link "${dir%/}/source" "${!inputs[@]}"
   fi
 }
 
 _nix_clean_old_gcroots() {
   local layout_dir=$1
 
-  /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -rf "$layout_dir/flake-inputs/"
-  /nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/rm -f "$layout_dir"/{nix,flake}-profile*
+  /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -rf "$layout_dir/flake-inputs/"
+  /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/rm -f "$layout_dir"/{nix,flake}-profile*
 }
 
 _nix_argsum_suffix() {
@@ -239,11 +244,11 @@
   if [ -n "$1" ]; then
 
     if has sha1sum; then
-      out=$(/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/sha1sum <<<"$1")
+      out=$(/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/sha1sum <<<"$1")
     elif has shasum; then
       out=$(shasum <<<"$1")
     else
-      # degrade gracefully both tools are not present
+      # degrade gracefully when both tools are not present
       return
     fi
     read -r checksum _ <<<"$out"
@@ -251,12 +256,6 @@
   fi
 }
 
-nix_direnv_watch_file() {
-  # shellcheck disable=2016
-  log_error '`nix_direnv_watch_file` is deprecated - use `watch_file`'
-  watch_file "$@"
-}
-
 _nix_direnv_watches() {
   local -n _watches=$1
   if [[ -z ${DIRENV_WATCHES-} ]]; then
@@ -355,10 +354,14 @@
   done
 
   if [[ ${#newer_files[@]} -gt 0 ]]; then
-    _nix_direnv_info "cache invalidated: files newer than cache:"
-    echo -n "$_NIX_DIRENV_LOG_PREFIX" >&2
-    printf "%s\n" "${newer_files[@]:0:5}" >&2
-    [[ ${#newer_files[@]} -gt 5 ]] && echo "And $((${#newer_files[@]} - 5)) more" >&2
+    local new_file_list
+    new_file_list="$(printf "  %s\n" "${newer_files[@]:0:5}")"
+    local and_n_more=""
+    if [[ ${#newer_files[@]} -gt 5 ]]; then
+      and_n_more="\n  and $((${#newer_files[@]} - 5)) more"
+    fi
+
+    _nix_direnv_info "$(printf "cache invalidated: files newer than cache:\n%s%s" "$new_file_list" "$and_n_more")"
   fi
 
   if [[ $profile_missing -eq 1 || $profile_rc_missing -eq 1 || ${#newer_files[@]} -gt 0 ]]; then
@@ -368,52 +371,64 @@
     else
       local tmp_profile_rc
       local tmp_profile="${layout_dir}/flake-tmp-profile.$$"
-      if tmp_profile_rc=$(_nix print-dev-env --profile "$tmp_profile" "$@"); then
+      local log_path="${layout_dir}/nix-output.log"
+      _nix_direnv_info "Renewing cache"
+      if tmp_profile_rc=$(_nix print-dev-env --profile "$tmp_profile" "$@" 2>"$log_path"); then
… 204 more lines
```
