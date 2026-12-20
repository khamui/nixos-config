# upstream-file-changed-home-khamui-.claude-skills-wizard-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed home:khamui/.claude/skills/wizard
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/wizard/template.sh /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/wizard/template.sh
--- /nix/store/vwwbwdk29k9xjv8vnjaxygbmscvwsgnp-source/skills/engineering/wizard/template.sh	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gfrs339van327gyhs3gvh2nqlfa12801-source/skills/engineering/wizard/template.sh	1970-01-01 01:00:01.000000000 +0100
@@ -90,7 +90,8 @@
 }
 
 # _existing KEY: current value of KEY in ENV_FILE, if any, with write_env's single
-# quotes or a plain dotenv double-quoted value undone.
+# quotes or a plain dotenv double-quoted value undone. Returns 1 when KEY isn't
+# saved, and 2 when it's saved but can't be decoded, so the caller asks again.
 _existing() {
   [[ -f "$ENV_FILE" ]] || return 1
   local line value sq="'\\''"; line=$(grep -E "^${1}=" "$ENV_FILE" | tail -n1) || return 1
@@ -98,21 +99,27 @@
   if [[ "$value" == \'*\' ]]; then value="${value:1:${#value}-2}"; value="${value//"$sq"/\'}"
   elif [[ "$value" == \"*\" ]]; then
     value="${value:1:${#value}-2}"
-    [[ "$value" == *[\\\$\"]* ]] && return 1   # escapes, $ or ": can't decode safely; ask again
+    [[ "$value" == *[\\\$\"]* ]] && return 2   # escapes, $ or ": can't decode safely; ask again
   fi
   printf '%s' "$value"
 }
 
 # ask KEY "Prompt" reads a value into $KEY. Offers the existing .env value as
 # a default on re-runs (Enter keeps it). Visible input (non-secret), edited
-# with Readline. Fails at EOF with no input.
+# with Readline. Fails at EOF with no input. A saved value it can't decode must
+# be typed again: a bare Enter re-prompts.
 ask() {
-  local key="$1" prompt="$2" current input s=$'\001' e=$'\002' p rc=0
-  current=$(_existing "$key" || true)
+  local key="$1" prompt="$2" current input s=$'\001' e=$'\002' p rc=0 existing_rc=0
+  current=$(_existing "$key") || existing_rc=$?
   # Readline needs the colour codes wrapped in \001..\002 to place the cursor.
   p="  $s$BOLD$e$prompt$s$RESET$e "
   [[ -n "$current" ]] && p+="$s$DIM$e[Enter keeps current]$s$RESET$e "
-  read -e -r -p "$p" input || rc=1
+  while :; do
+    input=""
+    read -e -r -p "$p" input || rc=1
+    (( existing_rc == 2 && !rc )) && [[ -z "$input" ]] || break
+    warn "couldn't read the saved $key in $ENV_FILE, so enter it again"
+  done
   if (( rc )) && [[ -z "$input" ]]; then return 1; fi
   [[ -z "$input" && -n "$current" ]] && input="$current"
   printf -v "$key" '%s' "$input"
@@ -120,15 +127,20 @@
 
 # ask_secret KEY "Prompt" is like ask, but input is hidden.
 ask_secret() {
-  local key="$1" prompt="$2" current input rc=0
-  current=$(_existing "$key" || true)
-  if [[ -n "$current" ]]; then
-    printf '  %s%s%s %s[Enter keeps current]%s ' "$BOLD" "$prompt" "$RESET" "$DIM" "$RESET"
-  else
-    printf '  %s%s%s ' "$BOLD" "$prompt" "$RESET"
-  fi
-  read -rs input || rc=1
-  printf '\n'
+  local key="$1" prompt="$2" current input rc=0 existing_rc=0
+  current=$(_existing "$key") || existing_rc=$?
+  while :; do
+    if [[ -n "$current" ]]; then
+      printf '  %s%s%s %s[Enter keeps current]%s ' "$BOLD" "$prompt" "$RESET" "$DIM" "$RESET"
+    else
+      printf '  %s%s%s ' "$BOLD" "$prompt" "$RESET"
+    fi
+    input=""
+    read -rs input || rc=1
+    printf '\n'
+    (( existing_rc == 2 && !rc )) && [[ -z "$input" ]] || break
+    warn "couldn't read the saved $key in $ENV_FILE, so enter it again"
+  done
   if (( rc )) && [[ -z "$input" ]]; then return 1; fi
   [[ -z "$input" && -n "$current" ]] && input="$current"
   printf -v "$key" '%s' "$input"
```
