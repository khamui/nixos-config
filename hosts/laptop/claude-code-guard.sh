# claude-code-guard: PreToolUse hook for Bash. Reads the hook JSON on stdin and
# blocks (exit 2) commands that would print secrets into Claude's context.
# The sandbox already hides secret files from Bash; this also catches what it
# cannot see, such as environment dumps and tokens printed by tools.

cmd=$(jq -r '.tool_input.command // empty')
[ -n "$cmd" ] || exit 0

block() {
  echo "Blocked by claude-code-guard: $1. Ask the user to run it themselves if it is really needed." >&2
  exit 2
}

has() { printf '%s' "$cmd" | grep -qiE -- "$1"; }

# templates hold no secrets
cmd_noenvtpl=$(printf '%s' "$cmd" | sed -E 's/\.env\.(example|sample|template|dist)//g')

# a separator, so `env` matches as a command and not inside a word
s='(^|[;&|(`[:space:]])'
e='([[:space:]]*($|[;&|)>]))'

# .env files (not .envrc, not process.env)
printf '%s' "$cmd_noenvtpl" | grep -qE "(^|[[:space:]/'\"=:])\.env(\.[[:alnum:]_-]+)?([[:space:]'\";|&)]|$)" && block ".env files hold secrets"

# private keys
has 'id_(rsa|ed25519|ecdsa|dsa)([^.[:alnum:]_]|$)' && block "SSH private key"
has 'deploy_key_[[:alnum:]_-]+([^.[:alnum:]_-]|$)' && block "SSH deploy key"
has '\.gnupg' && block "GnuPG keyring"

# environment dumps
has "${s}printenv" && block "printenv dumps the environment"
has "${s}(env|set|export -p|declare -[a-z]*x)${e}" && block "this dumps the environment"
has '/proc/[^[:space:]]*/environ' && block "process environment"

# tokens printed by tools
has 'gh[[:space:]]+auth[[:space:]]+token' && block "prints the GitHub token"
has 'gh[[:space:]]+auth[[:space:]]+status.*(-t|--show-token)' && block "prints the GitHub token"
has "${s}secret-tool[[:space:]]+(lookup|search)" && block "reads the keyring"

# credential files
has '(\.config/gh/hosts\.yml|langsmith\.json|\.claude/\.credentials\.json|/etc/flake-agent)' && block "credential file"

exit 0
