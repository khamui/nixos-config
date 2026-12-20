# upstream-file-changed-etc-bashrc-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/bashrc
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
--- /nix/store/hk3p23s1krwb8z9apj31pn87hw71idpr-etc-bashrc	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/gym511scp686znvk11lwyarqiz8r43ks-etc-bashrc	1970-01-01 01:00:01.000000000 +0100
@@ -1,21 +1,21 @@
 # /etc/bashrc: DO NOT EDIT -- this file has been generated automatically.
 
 # Only execute this file once per shell.
-if [ -n "$__ETC_BASHRC_SOURCED" ] || [ -n "$NOSYSBASHRC" ]; then return; fi
+if [ -n "${__ETC_BASHRC_SOURCED-}" ] || [ -n "${NOSYSBASHRC-}" ]; then return; fi
 __ETC_BASHRC_SOURCED=1
 
 # If the profile was not loaded in a parent process, source
 # it.  But otherwise don't do it because we don't want to
 # clobber overridden values of $PATH, etc.
-if [ -z "$__ETC_PROFILE_DONE" ]; then
+if [ -z "${__ETC_PROFILE_DONE-}" ]; then
     . /etc/profile
 fi
 
 # We are not always an interactive shell.
-if [ -n "$PS1" ]; then
+if [ -n "${PS1-}" ]; then
     # Show current working directory in VTE terminals window title.
 # Supports both bash and zsh, requires interactive shell.
-. /nix/store/8zfp33845w2hd5f3p6hyxm1878wc89d6-vte-0.84.1/etc/profile.d/vte.sh
+. /nix/store/g86917gyz537q1l8xhhy4dqf8i9ng1jr-vte-0.84.1/etc/profile.d/vte.sh
 
 if [ "$USER" = khamui ]; then
   __flake_agent_seen="${XDG_STATE_HOME:-$HOME/.local/state}/flake-agent/report-seen"
@@ -30,10 +30,10 @@
 set +h
 
 # Provide a nice prompt if the terminal supports it.
-if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
+if [ "${TERM-}" != "dumb" ] || [ -n "${INSIDE_EMACS-}" ]; then
   PROMPT_COLOR="1;31m"
   ((UID)) && PROMPT_COLOR="1;32m"
-  if [ -n "$INSIDE_EMACS" ]; then
+  if [ -n "${INSIDE_EMACS-}" ]; then
     # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
     PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
   else
@@ -44,7 +44,7 @@
   fi
 fi
 
-eval "$(/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/dircolors -b )"
+eval "$(/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/dircolors -b )"
 
 # Check whether we're running a version of Bash that has support for
 # programmable completion. If we do, enable all modules installed in
@@ -53,7 +53,7 @@
 # $XDG_DATA_DIRS/bash-completion/completions/
 # on demand, so they do not need to be sourced here.
 if shopt -q progcomp &>/dev/null; then
-  . "/nix/store/dmhfm4pypd50f8niha89vwr5j3wbfvbs-bash-completion-2.18.0/etc/profile.d/bash_completion.sh"
+  . "/nix/store/a8mxq21a6bmr8angw1l9b2p9pjk41jp3-bash-completion-2.18.0/etc/profile.d/bash_completion.sh"
   nullglobStatus=$(shopt -p nullglob)
   shopt -s nullglob
   for p in $NIX_PROFILES; do
```
