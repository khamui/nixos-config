# upstream-nvim-keymap-changed-x-plug-matchitvisualforward-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: nvim-keymap-changed x <Plug>(MatchitVisualForward): :<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if col("''") != col("$") | exe ":normal! m'" | endif<CR>gv`` → :<C-U>call matchit#Match_wrapper('',1,'v')<CR>:if line("''") != line(".") || col("''") != col("$") | exe ":normal! m'" | endif<CR>gv``
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf
