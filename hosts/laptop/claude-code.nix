# claude-code.nix
# Keeps secrets out of Claude Code's context (and so off Anthropic's servers).
# The policy lives in managed settings under /etc, root-owned: Claude cannot
# loosen it by editing ~/.claude/settings.json, and it wins over user settings.
#
# - deny rules: the Read/Grep/Glob tools never open these paths
# - sandbox (bubblewrap): Bash commands cannot read them either, and reach
#   only allowed hosts (others are prompted for or reviewed by auto mode)
# - guard hook: blocks env dumps and token-printing commands
# - allow/ask: read-only gh, git fetching and nix builds skip the prompt;
#   publishing or deleting (push, merge, gh api writes, secrets) asks
# - env: no telemetry, error reports or auto-updates
# Check with /status ("Enterprise managed settings (file)") and /sandbox.
{pkgs, ...}: let
  guard = pkgs.writeShellApplication {
    name = "claude-code-guard";
    runtimeInputs = with pkgs; [jq gnugrep gnused];
    text = builtins.readFile ./claude-code-guard.sh;
  };

  # Commands that run outside the sandbox (excludedCommands) are not
  # auto-allowed, so these spare the prompt for the ones that only read, build
  # or fetch. Anything that publishes or deletes still asks.
  allow = map (c: "Bash(${c})") [
    "cd"
    "cd *"

    # GitHub CLI: reading, checking out, watching CI
    "gh pr list *"
    "gh pr view *"
    "gh pr diff *"
    "gh pr checks *"
    "gh pr status *"
    "gh pr checkout *"
    "gh issue list *"
    "gh issue view *"
    "gh issue status *"
    "gh run list *"
    "gh run view *"
    "gh run watch *"
    "gh workflow list *"
    "gh workflow view *"
    "gh repo view *"
    "gh release list *"
    "gh release view *"
    "gh search *"
    "gh label list *"
    "gh browse *"
    "gh api *" # GET only; writing flags ask below

    # git: fetching (pushing asks)
    "git fetch *"
    "git pull *"
    "git clone *"

    # nix: evaluating, building, dev shells
    "nix build *"
    "nix eval *"
    "nix flake check *"
    "nix flake show *"
    "nix flake metadata *"
    "nix flake update *"
    "nix flake lock *"
    "nix fmt *"
    "nix search *"
    "nix path-info *"
    "nix log *"
    "nix why-depends *"
    "nix develop *"
    "nix shell *"
    "nix-shell *"
    "nh search *"
    "nh os build *"
  ];

  ask = map (c: "Bash(${c})") [
    "gh api * -X*"
    "gh api * --method*"
    "gh api * -f *"
    "gh api * -F *"
    "gh api * --field*"
    "gh api * --raw-field*"
    "gh api * --input*"
    "gh pr merge *"
    "gh repo delete *"
    "gh release delete *"
    "gh secret *"
    "gh variable *"
    "git push *"
  ];

  settings = {
    permissions.allow = allow;
    permissions.ask = ask;
    permissions.deny = [
      "Bash(gh auth token*)"
      "Read(.env)"
      "Read(.env.*)"
      # templates hold no secrets
      "Read(!.env.example)"
      "Read(!.env.sample)"
      "Read(!.env.template)"
      "Read(**/*.pem)"
      "Read(**/*.key)"
      "Read(~/.ssh/**)"
      "Read(~/.gnupg/**)"
      "Read(~/.config/gh/hosts.yml)"
      "Read(~/.local/share/keyrings/**)"
      "Read(~/.claude/.credentials.json)"
      "Read(~/.claude/langsmith.json)"
      "Read(//etc/flake-agent/**)"
    ];

    sandbox = {
      enabled = true;
      autoAllowBashIfSandboxed = true;
      # these need the keyring, the ssh agent or the nix daemon, which the
      # sandbox cuts off; they run outside it, still behind permissions and
      # the guard hook
      excludedCommands = [
        "gh *"
        "git push *"
        "git pull *"
        "git fetch *"
        "git clone *"
        "nix *"
        "nix-shell *"
        "nh *"
      ];
      # caches hold no secrets; tools fail without them
      filesystem.allowWrite = ["~/.cache" "~/.npm"];
      network.allowedDomains = [
        "channels.nixos.org"
        "*.cachix.org"
        "*.npmjs.org"
        "registry.yarnpkg.com"
        "nodejs.org"
        "github.com"
        "*.github.com"
        "*.githubusercontent.com"
        "registry.npmjs.org"
        "pypi.org"
        "files.pythonhosted.org"
        "crates.io"
        "static.crates.io"
        "cache.nixos.org"
      ];
    };

    hooks.PreToolUse = [
      {
        matcher = "Bash";
        hooks = [
          {
            type = "command";
            command = "${guard}/bin/claude-code-guard";
            onFailure = "block";
          }
        ];
      }
    ];

    env = {
      DISABLE_TELEMETRY = "1";
      DISABLE_ERROR_REPORTING = "1";
      DISABLE_AUTOUPDATER = "1"; # nix updates it
      # not CLAUDE_CODE_SUBPROCESS_ENV_SCRUB: on Linux it switches off
      # excludedCommands, so gh/nix/git push would fail in the sandbox. The
      # shell exports no secrets, and the guard blocks env dumps.
    };
  };
in {
  environment.etc."claude-code/managed-settings.json".text = builtins.toJSON settings;

  # the Linux sandbox runs on these
  environment.systemPackages = with pkgs; [bubblewrap socat];
}
