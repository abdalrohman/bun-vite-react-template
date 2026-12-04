#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$SCRIPT_DIR/hooks.config.json"
PAYLOAD=$(cat)

export HOOK_CONFIG="$CONFIG"
export HOOK_PAYLOAD="$PAYLOAD"
python3 <<'PYEOF'
import json
import os
import re
import shlex
import sys

try:
    payload = json.loads(os.environ["HOOK_PAYLOAD"])
    with open(os.environ["HOOK_CONFIG"], encoding="utf-8") as handle:
        config = json.load(handle)
except Exception:
    print("{}")
    sys.exit(0)

package_manager = config.get("enforcePackageManager", {})
if not package_manager.get("enabled", False):
    print("{}")
    sys.exit(0)

command = payload.get("tool_input", {}).get("command", "")
if not command:
    print("{}")
    sys.exit(0)

segments = re.split(r"\s*(?:&&|\|\||;|\|)\s*", command)
env_var_pattern = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*=.*$")

for segment in segments:
    try:
        tokens = shlex.split(segment)
    except ValueError:
        continue

    while tokens and env_var_pattern.match(tokens[0]):
        tokens.pop(0)
    if not tokens:
        continue

    head_one = os.path.basename(tokens[0])
    head_two = f"{head_one} {tokens[1]}" if len(tokens) > 1 else head_one

    for manager, alternative in package_manager.get("alternatives", {}).items():
        for blocked in alternative.get("commands", []):
            if head_two == blocked or head_one == blocked:
                replacement = alternative.get("replacements", {}).get(blocked, "bun")
                print(json.dumps({
                    "hookSpecificOutput": {
                        "hookEventName": "PreToolUse",
                        "permissionDecision": "deny",
                        "permissionDecisionReason": f"This project uses bun, not {manager}. Retry with: {replacement}."
                    }
                }))
                sys.exit(0)

print("{}")
PYEOF
