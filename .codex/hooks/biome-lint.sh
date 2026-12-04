#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$SCRIPT_DIR/hooks.config.json"
PAYLOAD=$(cat)

FILE_PATH=$(echo "$PAYLOAD" | python3 -c "import json,sys; print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null || echo "")
if [ -z "$FILE_PATH" ] || [ ! -s "$FILE_PATH" ]; then
  echo '{}'
  exit 0
fi

export HOOK_CONFIG="$CONFIG"
export HOOK_FILE_PATH="$FILE_PATH"
SHOULD_RUN=$(python3 -c "
import json, os
config = json.load(open(os.environ['HOOK_CONFIG']))
biome = config.get('biomeLint', {})
_, extension = os.path.splitext(os.environ['HOOK_FILE_PATH'])
print('yes' if biome.get('enabled', False) and extension in biome.get('extensions', []) else 'no')
" 2>/dev/null || echo "no")

if [ "$SHOULD_RUN" != "yes" ]; then
  echo '{}'
  exit 0
fi

PROJECT_ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
cd "$PROJECT_ROOT"
export PATH="$HOME/.bun/bin:$PATH"
LINT_OUTPUT=$(bunx biome check --no-errors-on-unmatched "$FILE_PATH" 2>&1) && LINT_EXIT=0 || LINT_EXIT=$?

if echo "$LINT_OUTPUT" | grep -qE "No files were processed|were provided but ignored"; then
  echo '{}'
  exit 0
fi

if [ "$LINT_EXIT" -ne 0 ] && [ -n "$LINT_OUTPUT" ]; then
  export HOOK_LINT_REASON="Biome found violations in $FILE_PATH. Fix every violation, then continue the original task.

$(echo "$LINT_OUTPUT" | tail -c 1500)"
  python3 -c "
import json, os
print(json.dumps({
    'decision': 'block',
    'reason': os.environ['HOOK_LINT_REASON'],
    'hookSpecificOutput': {'hookEventName': 'PostToolUse'}
}))
"
  exit 0
fi

echo '{}'
