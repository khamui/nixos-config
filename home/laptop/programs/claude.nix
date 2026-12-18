# claude.nix
# Matt Pocock's skills (github:mattpocock/skills), pinned in flake.lock.
# Every skill in the engineering and productivity sets is linked into
# ~/.claude/skills, so skills added upstream arrive with `nix flake update`.
# The issue-tracker skills (to-spec, to-tickets, triage, wayfinder,
# implement-spec) need `/setup-matt-pocock-skills` once per repo; they use the
# `gh` CLI for GitHub.
#
# Also `ccs`: a picker over recent Claude Code sessions in all projects.
{
  lib,
  pkgs,
  mattpocock-skills,
  ...
}: let
  categories = ["engineering" "productivity"];

  skillsIn = category: let
    dir = "${mattpocock-skills}/skills/${category}";
  in
    lib.mapAttrsToList (name: _: {
      name = ".claude/skills/${name}";
      value.source = "${dir}/${name}";
    })
    (lib.filterAttrs (_: type: type == "directory") (builtins.readDir dir));

  ccs = pkgs.writeShellApplication {
    name = "ccs";
    runtimeInputs = with pkgs; [coreutils findutils gnugrep gnused jq fzf tmux];
    text = builtins.readFile ./scripts/ccs.sh;
  };
in {
  home.file = lib.listToAttrs (lib.concatMap skillsIn categories);

  # LangSmith tracing plugin (langsmith-tracing) runs on Node 20+
  home.packages = [ccs pkgs.nodejs];

  # ~/.claude/langsmith.json stays a real, writable file: these settings are
  # merged over whatever is there, so a hand-added `api_key` survives.
  home.activation.langsmithSettings = lib.hm.dag.entryAfter ["writeBoundary"] ''
    f="$HOME/.claude/langsmith.json"
    run mkdir -p "$HOME/.claude"
    [ -s "$f" ] || echo "{}" > "$f"
    tmp=$(mktemp)
    ${pkgs.jq}/bin/jq '. + {
      enabled: false,
      agent_id: "claude-code-pro",
      api_url: "https://eu.api.smith.langchain.com",
      workspace_id: "9c7405c2-6c4b-4266-944d-51db8a644979"
    }' "$f" > "$tmp" && run install -m 600 "$tmp" "$f"
    rm -f "$tmp"
  '';

  # ~/.claude/settings.json stays writable for Claude Code; the security policy
  # lives in managed settings (hosts/laptop/claude-code.nix). This only drops
  # what undercuts it: the bypass-mode skip, a Bash rule that never matched,
  # and the LangSmith plugin, which sends transcripts to a third party.
  home.activation.claudeSettings = lib.hm.dag.entryAfter ["writeBoundary"] ''
    f="$HOME/.claude/settings.json"
    if [ -s "$f" ]; then
      tmp=$(mktemp)
      ${pkgs.jq}/bin/jq '
        del(.skipDangerousModePermissionPrompt)
        | if .permissions.deny then .permissions.deny -= ["Bash(**/.env)"] else . end
        | if .enabledPlugins then .enabledPlugins["langsmith-tracing@langsmith-claude-code-plugins"] = false else . end
      ' "$f" > "$tmp" && run install -m 600 "$tmp" "$f"
      rm -f "$tmp"
    fi
  '';

  # prefix + S: session picker as a popup over the current tmux window
  programs.tmux.extraConfig = ''
    bind S display-popup -E -w 90% -h 80% ${ccs}/bin/ccs
  '';

  # first shell of the day lists the latest sessions
  programs.zsh.initContent = lib.mkOrder 1550 "ccs --daily";

  my.tips = [
    {
      cmd = "ccs";
      hint = "recent Claude sessions in all projects; enter resumes, ctrl-n starts a new one there (tmux: prefix + S)";
    }
    {
      cmd = "/voice";
      hint = "in Claude Code: turn on dictation, then hold Space and talk";
    }
    {
      cmd = "/grill-me";
      hint = "in Claude Code: get interviewed until an idea is sharp";
    }
    {
      cmd = "/to-spec → /to-tickets → /implement";
      hint = "in Claude Code: conversation → GitHub spec → tickets → built (run /setup-matt-pocock-skills once per repo)";
    }
    {
      cmd = "/teach <topic>";
      hint = "in Claude Code: a guided learning path on a topic";
    }
    {
      cmd = "/prototype";
      hint = "in Claude Code: throwaway prototype to answer a design question";
    }
    {
      cmd = "/retro";
      hint = "in Claude Code: after a session, suggestions to improve your setup";
    }
  ];
}
