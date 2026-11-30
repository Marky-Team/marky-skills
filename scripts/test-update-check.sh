#!/usr/bin/env bash
# Tests for hooks/update-check.sh: the right update advice per environment.
# No network: a fake `curl` on PATH serves a newer remote version.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/bin"
printf '#!/usr/bin/env bash\necho "{\\"version\\": \\"99.0.0\\"}"\n' > "$TMP/bin/curl"
printf '#!/usr/bin/env bash\nexit 0\n' > "$TMP/bin/claude"
printf '#!/usr/bin/env bash\nexit 0\n' > "$TMP/bin/codex"
chmod +x "$TMP/bin/"*

# Build a fake plugin install at $1 (the path decides the environment).
mkplugin() { mkdir -p "$1/.claude-plugin" "$1/hooks"; cp "$ROOT/hooks/update-check.sh" "$1/hooks/"; echo '{"version": "0.1.0"}' > "$1/.claude-plugin/plugin.json"; }

run() { # run <plugin root> [remote] -> stdout of the hook, in a clean subshell
  local root="$1" remote="${2:-}" st; st="$(mktemp -d "$TMP/state.XXXX")"
  (
    unset CODEX_HOME CLAUDE_CODE_REMOTE CLAUDE_PLUGIN_ROOT MARKY_STATE_DIR
    export PATH="$TMP/bin:/usr/bin:/bin" HOME="$TMP" MARKY_STATE_DIR="$st" CLAUDE_PLUGIN_ROOT="$root"
    [[ -n "$remote" ]] && export CLAUDE_CODE_REMOTE=true
    bash "$root/hooks/update-check.sh"
  )
}

fail=0
check() { # check <name> <output> <must contain> [must NOT contain]
  if [[ "$2" == *"$3"* && ( -z "${4:-}" || "$2" != *"$4"* ) ]]; then echo "ok   $1"; else echo "FAIL $1: $2"; fail=1; fi
}

CLI="$TMP/home/.claude/plugins/cache/marky-skills/marky/0.1.0"
mkplugin "$CLI"
out="$(run "$CLI")"
check "local CLI offers Update now" "$out" "AskUserQuestion: Update now" "do NOT offer"
check "local CLI says new session" "$out" "NEW session"

SYNCED="$TMP/home/.claude/plugins/synced/abc_def"
mkplugin "$SYNCED"
out="$(run "$SYNCED")"
check "synced plugin: no Update now" "$out" "do NOT offer" "AskUserQuestion"
check "synced plugin: says new session" "$out" "start a new session"

out="$(run "$CLI" remote)"
check "cloud session: no Update now" "$out" "do NOT offer" "AskUserQuestion"

CODEX="$TMP/home/.codex/plugins/cache/marky-skills/marky/0.1.0"
mkplugin "$CODEX"
out="$(run "$CODEX")"
check "Codex: codex commands" "$out" "codex plugin marketplace upgrade marky-skills" "claude plugin"
check "Codex: no reconnect" "$out" "no need to disconnect"

ELSE="$TMP/elsewhere/marky"
mkplugin "$ELSE"
out="$(run "$ELSE")"
check "unknown location: no Update now" "$out" "do NOT offer" "AskUserQuestion"

if python3 -c 'import json,sys; json.loads(sys.argv[1])' "$out"; then echo "ok   output is valid JSON"; else echo "FAIL invalid JSON"; fail=1; fi
exit $fail
