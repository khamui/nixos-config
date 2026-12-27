# Changes

Written by flake-agent, newest first.

## 2026-12-27 — agent/update-2026-12-27 (green)

inputs: home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf, 0 config changes.

- ⚠ upstream `upstream-binary-removed-user-khamui-corepack-2026-12` binary-removed user:khamui/corepack: nodejs-slim-24.22.3-corepack
- ⚠ upstream `upstream-file-changed-etc-systemd-system-2026-12` file-changed etc/systemd/system
- ⚠ upstream `upstream-file-changed-etc-systemd-user-2026-12` file-changed etc/systemd/user
- ⚠ upstream `upstream-file-changed-etc-udev-rules.d-2026-12` file-changed etc/udev/rules.d
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-domain-modeling-2026-12` file-changed home:khamui/.claude/skills/domain-modeling
- ⚠ upstream `upstream-file-changed-home-khamui-.config-direnv-lib-hm-nix-direnv.sh-2026-12` file-changed home:khamui/.config/direnv/lib/hm-nix-direnv.sh

Versions:

- bind 9.20.31-host, 9.20.31-man → 9.20.32-host, 9.20.32-man
- claude-code 2.1.347 → 2.1.358
- cups 2.4.20, 2.4.20-man → 2.4.21, 2.4.21-man
- curl 8.23.0-bin, 8.23.0-man → 8.24.0-bin, 8.24.0-man
- dbus 1.16.4, 1.16.4-doc, 1.16.4-man → 1.16.6, 1.16.6-doc, 1.16.6-man
- delta 0.23.0 → 0.25.0
- firefox 162.0.1 → 162.0.2
- gawk 5.4.1, 5.4.1-info, 5.4.1-man → 5.4.2, 5.4.2-info, 5.4.2-man
- getent-glibc 2.44-79 → 2.44-94
- gh 2.107.0 → 2.108.0
- glibc 2.44-79-bin → 2.44-94-bin
- glibc-locales 2.44-79 → 2.44-94
- google-chrome 159.0.8154.107 → 159.0.8154.112
- kmod 31, 31-man → 34.2, 34.2-man
- libxfce4ui 4.20.2 → 4.20.3
- linux-pam 1.7.3, 1.7.3-doc, 1.7.3-man → 1.7.4, 1.7.4-doc, 1.7.4-man
- man-db 2.13.1, 2.13.1-doc → 2.13.3, 2.13.3-doc
- nano 9.3, 9.3-doc, 9.3-info, 9.3-man → 9.4, 9.4-doc, 9.4-info, 9.4-man
- nix 2.35.6, 2.35.6-doc, 2.35.6-man → 2.35.6+1, 2.35.6+1-doc, 2.35.6+1-man
- nodejs 24.22.3 → 26.15.1
- opencode 2.5.1 → 2.6.7
- starship 1.28.0 → 1.28.1
- teams-for-linux 2.34.0 → 2.35.1
- xfce4-panel 4.20.8 → 4.20.9
- xfce4-session 4.20.4 → 4.20.5
- xterm 412 → 414
- zsh 5.9.2, 5.9.2-man → 5.9.3, 5.9.3-man
- zstd 1.6.0-bin, 1.6.0-man → 1.6.0-bin, 1.6.0-doc, 1.6.0-man

## 2026-12-20 — agent/update-2026-12-20 (green)

inputs: home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf, 0 config changes.

- ⚠ upstream `upstream-package-removed-nixos-rebuild-ng-2026-12` package-removed nixos-rebuild-ng: 27.05
- ⚠ upstream `upstream-nvim-keymap-changed-x-plug-matchitvisualforward-2026-12` nvim-keymap-changed x <Plug>(MatchitVisualForward): :<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if col("''") != col("$") | exe ":normal! m'" | endif<CR>gv`` → :<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if line("''") != line(".") || col("''") != col("$") | exe ":normal! m'" | endif<CR>gv``
- ⚠ upstream `upstream-nvim-keymap-removed-x-q-2026-12` nvim-keymap-removed x Q: mode() ==# 'V' ? ':normal! @<C-R>=reg_recorded()<CR><CR>' : 'Q'
- ⚠ upstream `upstream-file-changed-etc-bash-logout-2026-12` file-changed etc/bash_logout
- ⚠ upstream `upstream-file-changed-etc-bashrc-2026-12` file-changed etc/bashrc
- ⚠ upstream `upstream-file-changed-etc-profile-2026-12` file-changed etc/profile
- ⚠ upstream `upstream-file-changed-etc-systemd-system-2026-12` file-changed etc/systemd/system
- ⚠ upstream `upstream-file-changed-etc-systemd-user-2026-12` file-changed etc/systemd/user
- ⚠ upstream `upstream-file-changed-etc-udev-rules.d-2026-12` file-changed etc/udev/rules.d
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-code-review-2026-12` file-changed home:khamui/.claude/skills/code-review
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-implement-2026-12` file-changed home:khamui/.claude/skills/implement
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-improve-codebase-arc-2026-12` file-changed home:khamui/.claude/skills/improve-codebase-architecture
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-setup-matt-pocock-sk-2026-12` file-changed home:khamui/.claude/skills/setup-matt-pocock-skills
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-teach-2026-12` file-changed home:khamui/.claude/skills/teach
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-wayfinder-2026-12` file-changed home:khamui/.claude/skills/wayfinder
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-wizard-2026-12` file-changed home:khamui/.claude/skills/wizard

Versions:

- atuin 18.26.0 → 18.28.0
- claude-code 2.1.337 → 2.1.347
- firefox 162.0 → 162.0.1
- fontconfig 2.18.3-bin → 2.18.4-bin
- fzf 0.75.0, 0.75.0-man → 0.76.0, 0.76.0-man
- getent-glibc 2.44-57 → 2.44-79
- gh 2.106.1 → 2.107.0
- glibc 2.44-57-bin → 2.44-79-bin
- glibc-locales 2.44-57 → 2.44-79
- google-chrome 159.0.8154.58 → 159.0.8154.107
- lazygit 0.66.3 → 0.68.0
- linux-pam 1.7.2, 1.7.2-doc, 1.7.2-man → 1.7.3, 1.7.3-doc, 1.7.3-man
- nix-index-with-full-db 0.1.11 → 0.1.12
- nixos-rebuild 27.05 (added)
- nixos-rebuild-ng 27.05 (removed)
- opencode 2.5.0 → 2.5.1
- pipewire 1.6.11, 1.6.11-doc, 1.6.11-man → 1.6.12, 1.6.12-doc, 1.6.12-man
- shadow 4.20.3, 4.20.3-man, 4.20.3-su → 4.20.4, 4.20.4-man, 4.20.4-su
- starship 1.27.0 → 1.28.0
- teams-for-linux 2.33.1 → 2.34.0
- thunar 4.20.10 → 4.20.11
- upower 1.91.5 → 1.91.6
- wireplumber 0.5.20, 0.5.20-doc → 0.5.21, 0.5.21-doc
- wpa_supplicant 2.12 → 2.12.2
- xdg-desktop-portal-xapp 1.2.3 → 1.2.4
- xfdesktop 4.20.2 → 4.20.3
- zstd 1.5.7-bin, 1.5.7-man → 1.6.0-bin, 1.6.0-man

## 2026-12-13 — agent/update-2026-12-13 (green)

inputs: home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf, 0 config changes.

- ⚠ upstream `upstream-zsh-binding-removed-r-2026-12` zsh-binding-removed -R " "-">": self-insert
- ⚠ upstream `upstream-zsh-binding-removed-2026-12` zsh-binding-removed "?": self-atuin-ai-question-mark
- ⚠ upstream `upstream-zsh-binding-removed-r-2026-12-2` zsh-binding-removed -R "@"-"~": self-insert
- ⚠ upstream `upstream-file-changed-etc-systemd-system-2026-12` file-changed etc/systemd/system
- ⚠ upstream `upstream-file-changed-etc-systemd-user-2026-12` file-changed etc/systemd/user
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-ask-matt-2026-12` file-changed home:khamui/.claude/skills/ask-matt
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-grilling-2026-12` file-changed home:khamui/.claude/skills/grilling
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-setup-matt-pocock-sk-2026-12` file-changed home:khamui/.claude/skills/setup-matt-pocock-skills
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-tdd-2026-12` file-changed home:khamui/.claude/skills/tdd
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-teach-2026-12` file-changed home:khamui/.claude/skills/teach
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-wayfinder-2026-12` file-changed home:khamui/.claude/skills/wayfinder

Versions:

- atuin 18.24.8 → 18.26.0
- claude-code 2.1.332 → 2.1.337
- firefox 161.0 → 162.0
- gh 2.106.0 → 2.106.1
- gh-dash 4.26.3 → 4.27.0
- google-chrome 158.0.8127.88 → 159.0.8154.58
- opencode 2.4.1 → 2.5.0
- rofi-unwrapped 2.1.1 → 2.1.2
- thunderbird 161.0 → 162.0
- wireplumber 0.5.19, 0.5.19-doc → 0.5.20, 0.5.20-doc
- xdg-desktop-portal-xapp 1.1.3 → 1.2.3
- xfce4-screenshooter 1.11.3 → 1.11.4
- zoxide 0.10.0 → 0.11.0

## 2026-12-06 — agent/update-2026-12-06 (green)

inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf, 0 config changes.

- ⚠ upstream `upstream-file-changed-etc-systemd-system-2026-12` file-changed etc/systemd/system
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-ask-matt-2026-12` file-changed home:khamui/.claude/skills/ask-matt
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-code-review-2026-12` file-changed home:khamui/.claude/skills/code-review
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-domain-modeling-2026-12` file-changed home:khamui/.claude/skills/domain-modeling
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-grilling-2026-12` file-changed home:khamui/.claude/skills/grilling
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-handoff-2026-12` file-changed home:khamui/.claude/skills/handoff
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-implement-2026-12` file-changed home:khamui/.claude/skills/implement
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-implement-spec-2026-12` file-changed home:khamui/.claude/skills/implement-spec
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-improve-codebase-arc-2026-12` file-changed home:khamui/.claude/skills/improve-codebase-architecture
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-prototype-2026-12` file-changed home:khamui/.claude/skills/prototype
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-retro-2026-12` file-changed home:khamui/.claude/skills/retro
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-setup-matt-pocock-sk-2026-12` file-changed home:khamui/.claude/skills/setup-matt-pocock-skills
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-wayfinder-2026-12` file-changed home:khamui/.claude/skills/wayfinder
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-wizard-2026-12` file-changed home:khamui/.claude/skills/wizard

## 2026-11-29 — agent/update-2026-11-29 (green)

inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf, 1 config change.

- ✓ `ccs-missing-projects-dir-2026-11` ccs: tolerate a missing Claude projects directory
- ⚠ upstream `upstream-file-changed-etc-dbus-1-2026-11` file-changed etc/dbus-1
- ⚠ upstream `upstream-file-changed-etc-lsb-release-2026-11` file-changed etc/lsb-release
- ⚠ upstream `upstream-file-changed-etc-os-release-2026-11` file-changed etc/os-release
- ⚠ upstream `upstream-file-changed-etc-systemd-system-2026-11` file-changed etc/systemd/system
- ⚠ upstream `upstream-file-changed-etc-systemd-user-2026-11` file-changed etc/systemd/user
- ⚠ upstream `upstream-file-changed-etc-udev-rules.d-2026-11` file-changed etc/udev/rules.d
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-domain-modeling-2026-11` file-changed home:khamui/.claude/skills/domain-modeling
- ⚠ upstream `upstream-file-changed-home-khamui-.claude-skills-to-tickets-2026-11` file-changed home:khamui/.claude/skills/to-tickets

## 2026-11-22 — agent/update-2026-11-22-2 (green)

inputs: alacritty-theme, home-manager, nixpkgs, nvf, 3 config changes.

- ✓ `nvf-homemodules-rename-2026-11` nvf: use homeModules instead of homeManagerModules
- ✓ `hm-ssh-addkeystoagent-2026-11` home-manager: move ssh addKeysToAgent to settings."*".AddKeysToAgent
- ⛔ `drop-tsserver-hash-override-2026-11` needs review: laptop: drop typescript-language-server pnpmDeps hash override
- ⚠ upstream `upstream-binary-removed-system-fusermount-2026-11` binary-removed system/fusermount: fuse-2.9.9-bin
- ⚠ upstream `upstream-binary-removed-system-mount.fuse-2026-11` binary-removed system/mount.fuse: fuse-2.9.9-bin
- ⚠ upstream `upstream-binary-removed-system-systemd-sysupdate-2026-11` binary-removed system/systemd-sysupdate: systemd-261.3
- ⚠ upstream `upstream-binary-removed-system-ulockmgr-server-2026-11` binary-removed system/ulockmgr_server: fuse-2.9.9-bin
- ⚠ upstream `upstream-nvim-keymap-changed-n-h-2026-11` nvim-keymap-changed n ;;h: <callback: Swap Buffer Left> → <callback: Swap Buffer Left [Smart Splits]>
- ⚠ upstream `upstream-nvim-keymap-changed-n-j-2026-11` nvim-keymap-changed n ;;j: <callback: Swap Buffer Down> → <callback: Swap Buffer Down [Smart Splits]>
- ⚠ upstream `upstream-nvim-keymap-changed-n-k-2026-11` nvim-keymap-changed n ;;k: <callback: Swap Buffer Up> → <callback: Swap Buffer Up [Smart Splits]>
- ⚠ upstream `upstream-nvim-keymap-changed-n-l-2026-11` nvim-keymap-changed n ;;l: <callback: Swap Buffer Right> → <callback: Swap Buffer Right [Smart Splits]>
- ⚠ upstream `upstream-nvim-keymap-changed-n-m-k-2026-11` nvim-keymap-changed n <M-k>: <callback: Resize Window/Pane Up> → <callback: Resize Window/Pane Up [Smart Splits]>
- ⚠ upstream `upstream-nvim-keymap-changed-n-m-h-2026-11` nvim-keymap-changed n <M-h>: <callback: Resize Window/Pane Left> → <callback: Resize Window/Pane Left [Smart Splits]>
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-f-2026-11` tmux-binding-changed copy-mode F: command-prompt -1 -p "(jump backward)" { send-keys -X jump-backward -- "%%" } → command-prompt -1P -p "(jump backward)" { send-keys -X jump-backward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-t-2026-11` tmux-binding-changed copy-mode T: command-prompt -1 -p "(jump to backward)" { send-keys -X jump-to-backward -- "%%" } → command-prompt -1P -p "(jump to backward)" { send-keys -X jump-to-backward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-f-2026-11-2` tmux-binding-changed copy-mode f: command-prompt -1 -p "(jump forward)" { send-keys -X jump-forward -- "%%" } → command-prompt -1P -p "(jump forward)" { send-keys -X jump-forward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-g-2026-11` tmux-binding-changed copy-mode g: command-prompt -p "(goto line)" { send-keys -X goto-line -- "%%" } → command-prompt -P -p "(goto line)" { send-keys -X goto-line -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-r-2026-11` tmux-binding-changed copy-mode r: send-keys -X refresh-from-pane → send-keys -X refresh-now
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-t-2026-11-2` tmux-binding-changed copy-mode t: command-prompt -1 -p "(jump to forward)" { send-keys -X jump-to-forward -- "%%" } → command-prompt -1P -p "(jump to forward)" { send-keys -X jump-to-forward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-1-2026-11` tmux-binding-changed copy-mode M-1: command-prompt -N -I 1 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 1 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-2-2026-11` tmux-binding-changed copy-mode M-2: command-prompt -N -I 2 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 2 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-3-2026-11` tmux-binding-changed copy-mode M-3: command-prompt -N -I 3 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 3 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-4-2026-11` tmux-binding-changed copy-mode M-4: command-prompt -N -I 4 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 4 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-5-2026-11` tmux-binding-changed copy-mode M-5: command-prompt -N -I 5 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 5 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-6-2026-11` tmux-binding-changed copy-mode M-6: command-prompt -N -I 6 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 6 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-7-2026-11` tmux-binding-changed copy-mode M-7: command-prompt -N -I 7 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 7 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-8-2026-11` tmux-binding-changed copy-mode M-8: command-prompt -N -I 8 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 8 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-m-9-2026-11` tmux-binding-changed copy-mode M-9: command-prompt -N -I 9 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 9 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-c-r-2026-11` tmux-binding-changed copy-mode C-r: command-prompt -i -I "#{pane_search_string}" -T search -p "(search up)" { send-keys -X search-backward-incremental -- "%%" } → command-prompt -Pi -I "#{pane_search_string}" -T search -p "(search up)" { send-keys -X search-backward-incremental -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-c-s-2026-11` tmux-binding-changed copy-mode C-s: command-prompt -i -I "#{pane_search_string}" -T search -p "(search down)" { send-keys -X search-forward-incremental -- "%%" } → command-prompt -Pi -I "#{pane_search_string}" -T search -p "(search down)" { send-keys -X search-forward-incremental -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-2026-11` tmux-binding-changed copy-mode-vi /: command-prompt -T search -p "(search down)" { send-keys -X search-forward -- "%%" } → command-prompt -P -T search -p "(search down)" { send-keys -X search-forward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-1-2026-11` tmux-binding-changed copy-mode-vi 1: command-prompt -N -I 1 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 1 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-2-2026-11` tmux-binding-changed copy-mode-vi 2: command-prompt -N -I 2 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 2 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-3-2026-11` tmux-binding-changed copy-mode-vi 3: command-prompt -N -I 3 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 3 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-4-2026-11` tmux-binding-changed copy-mode-vi 4: command-prompt -N -I 4 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 4 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-5-2026-11` tmux-binding-changed copy-mode-vi 5: command-prompt -N -I 5 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 5 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-6-2026-11` tmux-binding-changed copy-mode-vi 6: command-prompt -N -I 6 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 6 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-7-2026-11` tmux-binding-changed copy-mode-vi 7: command-prompt -N -I 7 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 7 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-8-2026-11` tmux-binding-changed copy-mode-vi 8: command-prompt -N -I 8 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 8 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-9-2026-11` tmux-binding-changed copy-mode-vi 9: command-prompt -N -I 9 -p (repeat) { send-keys -N "%%" } → command-prompt -NP -I 9 -p (repeat) { send-keys -N "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-2026-11-2` tmux-binding-changed copy-mode-vi :: command-prompt -p "(goto line)" { send-keys -X goto-line -- "%%" } → command-prompt -P -p "(goto line)" { send-keys -X goto-line -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-2026-11-3` tmux-binding-changed copy-mode-vi ?: command-prompt -T search -p "(search up)" { send-keys -X search-backward -- "%%" } → command-prompt -P -T search -p "(search up)" { send-keys -X search-backward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-f-2026-11` tmux-binding-changed copy-mode-vi F: command-prompt -1 -p "(jump backward)" { send-keys -X jump-backward -- "%%" } → command-prompt -1P -p "(jump backward)" { send-keys -X jump-backward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-t-2026-11` tmux-binding-changed copy-mode-vi T: command-prompt -1 -p "(jump to backward)" { send-keys -X jump-to-backward -- "%%" } → command-prompt -1P -p "(jump to backward)" { send-keys -X jump-to-backward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-f-2026-11-2` tmux-binding-changed copy-mode-vi f: command-prompt -1 -p "(jump forward)" { send-keys -X jump-forward -- "%%" } → command-prompt -1P -p "(jump forward)" { send-keys -X jump-forward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-r-2026-11` tmux-binding-changed copy-mode-vi r: send-keys -X refresh-from-pane → send-keys -X refresh-now
- ⚠ upstream `upstream-tmux-binding-changed-copy-mode-vi-t-2026-11-2` tmux-binding-changed copy-mode-vi t: command-prompt -1 -p "(jump to forward)" { send-keys -X jump-to-forward -- "%%" } → command-prompt -1P -p "(jump to forward)" { send-keys -X jump-to-forward -- "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-2026-11` tmux-binding-changed prefix \': command-prompt -T window-target -p index { select-window -t ":%%" } → command-prompt -p index { select-window -t ":%%" }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-.-2026-11` tmux-binding-changed prefix .: command-prompt -T target { move-window -t "%%" } → command-prompt { move-window -t "%%" }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-2026-11-2` tmux-binding-changed prefix >: display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -x P -y P "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z } → display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -x P -y P "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{==:#{pane_mode},copy-mode},#{?copy_line_numbers,Hide Line Numbers,Show Line Numbers},}" L { send-keys -X line-numbers-toggle } "#{?#{==:#{pane_mode},copy-mode},#{?refresh_active,Refresh Off,Refresh On},}" r { send-keys -X refresh-toggle } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{#{pane_floating_flag}},Move,}" '' { display-menu -T "#[align=centre]Move" -x L -y L Centre c { move-pane -P centre } '' "Top Left" 1 { move-pane -P top-left } "Top Right" 2 { move-pane -P top-right } "Bottom Left" 3 { move-pane -P bottom-left } "Bottom Right" 4 { move-pane -P bottom-right } '' Top t { move-pane -P top-centre } Bottom b { move-pane -P bottom-centre } Left l { move-pane -P centre-left } Right r { move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Move & Resize,}" '' { display-menu -T "#[align=centre]Move & Resize" -x L -y L Fill 0 { resize-pane -x "100%" -y "100%" ; move-pane -P top-left } '' "Top Left" 1 { resize-pane -x "50%" -y "50%" ; move-pane -P top-left } "Top Right" 2 { resize-pane -x "50%" -y "50%" ; move-pane -P top-right } "Bottom Left" 3 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-left } "Bottom Right" 4 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-right } '' Top t { resize-pane -x "100%" -y "50%" ; move-pane -P top-centre } Bottom b { resize-pane -x "100%" -y "50%" ; move-pane -P bottom-centre } Left l { resize-pane -x "50%" -y "100%" ; move-pane -P centre-left } Right r { resize-pane -x "50%" -y "100%" ; move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Tile,}" t { join-pane } "#{?#{!:#{pane_floating_flag}},Float,}" f { break-pane -W } "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-m-up-2026-11` tmux-binding-changed prefix M-Up: -r resize-pane -U 5 → -r if-shell -F "#{?floating_pane_flag}" { resize-pane -D -5 } { resize-pane -U 5 }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-m-left-2026-11` tmux-binding-changed prefix M-Left: -r resize-pane -L 5 → -r if-shell -F "#{?floating_pane_flag}" { resize-pane -R -5 } { resize-pane -L 5 }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-c-up-2026-11` tmux-binding-changed prefix C-Up: -r resize-pane -U → -r if-shell -F "#{?floating_pane_flag}" { resize-pane -D -1 } { resize-pane -U -- }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-c-down-2026-11` tmux-binding-changed prefix C-Down: -r resize-pane -D → -r resize-pane -D --
- ⚠ upstream `upstream-tmux-binding-changed-prefix-c-left-2026-11` tmux-binding-changed prefix C-Left: -r resize-pane -L → -r if-shell -F "#{?floating_pane_flag}" { resize-pane -R -1 } { resize-pane -L -- }
- ⚠ upstream `upstream-tmux-binding-changed-prefix-c-right-2026-11` tmux-binding-changed prefix C-Right: -r resize-pane -R → -r resize-pane -R --
- ⚠ upstream `upstream-tmux-binding-changed-root-mousedown1border-2026-11` tmux-binding-changed root MouseDown1Border: select-pane -M → select-pane -t =
- ⚠ upstream `upstream-tmux-binding-changed-root-mousedown3pane-2026-11` tmux-binding-changed root MouseDown3Pane: if-shell -F -t = "#{||:#{mouse_any_flag},#{&&:#{pane_in_mode},#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}}}" { select-pane -t = ; send-keys -M } { display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -t = -x M -y M "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z } } → if-shell -F -t = "#{||:#{mouse_any_flag},#{&&:#{pane_in_mode},#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}}}" { select-pane -t = ; send-keys -M } { display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -t = -x M -y M "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{==:#{pane_mode},copy-mode},#{?copy_line_numbers,Hide Line Numbers,Show Line Numbers},}" L { send-keys -X line-numbers-toggle } "#{?#{==:#{pane_mode},copy-mode},#{?refresh_active,Refresh Off,Refresh On},}" r { send-keys -X refresh-toggle } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{#{pane_floating_flag}},Move,}" '' { display-menu -T "#[align=centre]Move" -x L -y L Centre c { move-pane -P centre } '' "Top Left" 1 { move-pane -P top-left } "Top Right" 2 { move-pane -P top-right } "Bottom Left" 3 { move-pane -P bottom-left } "Bottom Right" 4 { move-pane -P bottom-right } '' Top t { move-pane -P top-centre } Bottom b { move-pane -P bottom-centre } Left l { move-pane -P centre-left } Right r { move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Move & Resize,}" '' { display-menu -T "#[align=centre]Move & Resize" -x L -y L Fill 0 { resize-pane -x "100%" -y "100%" ; move-pane -P top-left } '' "Top Left" 1 { resize-pane -x "50%" -y "50%" ; move-pane -P top-left } "Top Right" 2 { resize-pane -x "50%" -y "50%" ; move-pane -P top-right } "Bottom Left" 3 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-left } "Bottom Right" 4 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-right } '' Top t { resize-pane -x "100%" -y "50%" ; move-pane -P top-centre } Bottom b { resize-pane -x "100%" -y "50%" ; move-pane -P bottom-centre } Left l { resize-pane -x "50%" -y "100%" ; move-pane -P centre-left } Right r { resize-pane -x "50%" -y "100%" ; move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Tile,}" t { join-pane } "#{?#{!:#{pane_floating_flag}},Float,}" f { break-pane -W } "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z } }
- ⚠ upstream `upstream-tmux-binding-changed-root-mousedown3statusleft-2026-11` tmux-binding-changed root MouseDown3StatusLeft: display-menu -T "#[align=centre]#{session_name}" -t = -x M -y W Next n { switch-client -n } Previous p { switch-client -p } '' Renumber N { move-window -r } Rename r { command-prompt -I "#S" { rename-session "%%" } } Detach d { detach-client } '' "New Session" s { new-session } "New Window" w { new-window } → run-shell -C "display-menu -t= -xM -yW -T '#[align=centre]#{session_name}'  #{S/t:#{?#{&&:#{<:#{loop_index},6},#{!:#{session_active}}},'Switch To #[underscore]#{session_name}' '' {switch-client -t=#{session_id}#} ,}} '' 'Renumber' 'N' {move-window -r} 'Rename' 'r' {command-prompt -I '#S' {rename-session -- '%%'}} 'Detach' 'd' {detach-client} '' 'New Session' 's' {new-session} 'New Window' 'w' {new-window}"
- ⚠ upstream `upstream-tmux-binding-changed-root-m-mousedown3pane-2026-11` tmux-binding-changed root M-MouseDown3Pane: display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -t = -x M -y M "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z } → display-menu -T "#[align=centre]#{pane_index} (#{pane_id})" -t = -x M -y M "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Top,}" < { send-keys -X history-top } "#{?#{m/r:(copy|view)-mode,#{pane_mode}},Go To Bottom,}" > { send-keys -X history-bottom } '' "#{?#{==:#{pane_mode},copy-mode},#{?copy_line_numbers,Hide Line Numbers,Show Line Numbers},}" L { send-keys -X line-numbers-toggle } "#{?#{==:#{pane_mode},copy-mode},#{?refresh_active,Refresh Off,Refresh On},}" r { send-keys -X refresh-toggle } '' "#{?#{&&:#{buffer_size},#{!:#{pane_in_mode}}},Paste #[underscore]#{=/9/...:buffer_sample},}" p { paste-buffer } '' "#{?mouse_word,Search For #[underscore]#{=/9/...:mouse_word},}" C-r { if-shell -F "#{?#{m/r:(copy|view)-mode,#{pane_mode}},0,1}" "copy-mode -t=" ; send-keys -X -t = search-backward -- "#{q:mouse_word}" } "#{?mouse_word,Type #[underscore]#{=/9/...:mouse_word},}" C-y { copy-mode -q ; send-keys -l "#{q:mouse_word}" } "#{?mouse_word,Copy #[underscore]#{=/9/...:mouse_word},}" c { copy-mode -q ; set-buffer "#{q:mouse_word}" } "#{?mouse_line,Copy Line,}" l { copy-mode -q ; set-buffer "#{q:mouse_line}" } '' "#{?mouse_hyperlink,Type #[underscore]#{=/9/...:mouse_hyperlink},}" C-h { copy-mode -q ; send-keys -l "#{q:mouse_hyperlink}" } "#{?mouse_hyperlink,Copy #[underscore]#{=/9/...:mouse_hyperlink},}" h { copy-mode -q ; set-buffer "#{q:mouse_hyperlink}" } '' "#{?#{#{pane_floating_flag}},Move,}" '' { display-menu -T "#[align=centre]Move" -x L -y L Centre c { move-pane -P centre } '' "Top Left" 1 { move-pane -P top-left } "Top Right" 2 { move-pane -P top-right } "Bottom Left" 3 { move-pane -P bottom-left } "Bottom Right" 4 { move-pane -P bottom-right } '' Top t { move-pane -P top-centre } Bottom b { move-pane -P bottom-centre } Left l { move-pane -P centre-left } Right r { move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Move & Resize,}" '' { display-menu -T "#[align=centre]Move & Resize" -x L -y L Fill 0 { resize-pane -x "100%" -y "100%" ; move-pane -P top-left } '' "Top Left" 1 { resize-pane -x "50%" -y "50%" ; move-pane -P top-left } "Top Right" 2 { resize-pane -x "50%" -y "50%" ; move-pane -P top-right } "Bottom Left" 3 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-left } "Bottom Right" 4 { resize-pane -x "50%" -y "50%" ; move-pane -P bottom-right } '' Top t { resize-pane -x "100%" -y "50%" ; move-pane -P top-centre } Bottom b { resize-pane -x "100%" -y "50%" ; move-pane -P bottom-centre } Left l { resize-pane -x "50%" -y "100%" ; move-pane -P centre-left } Right r { resize-pane -x "50%" -y "100%" ; move-pane -P centre-right } } "#{?#{#{pane_floating_flag}},Tile,}" t { join-pane } "#{?#{!:#{pane_floating_flag}},Float,}" f { break-pane -W } "#{?#{!:#{pane_floating_flag}},Horizontal Split,}" h { split-window -h } "#{?#{!:#{pane_floating_flag}},Vertical Split,}" v { split-window -v } '' "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Up,}" u { swap-pane -U } "#{?#{&&:#{!:#{pane_floating_flag}},#{>:#{window_panes},1}},Swap Down,}" d { swap-pane -D } "#{?pane_marked_set,,-}Swap Marked" s { swap-pane } '' Kill X { kill-pane } Respawn R { respawn-pane -k } "#{?pane_marked,Unmark,Mark}" m { select-pane -m } "#{?#{>:#{window_panes},1},,-}#{?window_zoomed_flag,Unzoom,Zoom}" z { resize-pane -Z }
- ⚠ upstream `upstream-tmux-binding-changed-root-m-mousedown3statusleft-2026-11` tmux-binding-changed root M-MouseDown3StatusLeft: display-menu -T "#[align=centre]#{session_name}" -t = -x M -y W Next n { switch-client -n } Previous p { switch-client -p } '' Renumber N { move-window -r } Rename r { command-prompt -I "#S" { rename-session "%%" } } Detach d { detach-client } '' "New Session" s { new-session } "New Window" w { new-window } → run-shell -C "display-menu -t= -xM -yW -T '#[align=centre]#{session_name}'  #{S/t:#{?#{&&:#{<:#{loop_index},6},#{!:#{session_active}}},'Switch To #[underscore]#{session_name}' '' {switch-client -t=#{session_id}#} ,}} '' 'Renumber' 'N' {move-window -r} 'Rename' 'r' {command-prompt -I '#S' {rename-session -- '%%'}} 'Detach' 'd' {detach-client} '' 'New Session' 's' {new-session} 'New Window' 'w' {new-window}"
- ⚠ upstream `upstream-tmux-binding-removed-root-c-mousedown1pane-2026-11` tmux-binding-removed root C-MouseDown1Pane: swap-pane -s @
