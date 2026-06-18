#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG="$SCRIPT_DIR/hooks.config.json"
PAYLOAD=$(cat)

export HOOK_CONFIG="$CONFIG"
export HOOK_PAYLOAD="$PAYLOAD"
python3 -c "
import json, os, sys

try:
    payload = json.loads(os.environ['HOOK_PAYLOAD'])
    config = json.load(open(os.environ['HOOK_CONFIG']))
except Exception:
    print('{}')
    sys.exit(0)

package_manager = config.get('enforcePackageManager', {})
if not package_manager.get('enabled', False):
    print('{}')
    sys.exit(0)

command = payload.get('tool_input', {}).get('command', '').lstrip()
for manager, alternative in package_manager.get('alternatives', {}).items():
    for blocked in alternative.get('commands', []):
        if command.startswith(blocked):
            replacement = alternative.get('replacements', {}).get(blocked, 'bun')
            print(json.dumps({
                'hookSpecificOutput': {
                    'hookEventName': 'PreToolUse',
                    'permissionDecision': 'deny',
                    'permissionDecisionReason': f'This project uses bun, not {manager}. Retry with: {replacement}.'
                }
            }))
            sys.exit(0)

print('{}')
"
