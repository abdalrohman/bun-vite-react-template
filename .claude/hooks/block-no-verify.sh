#!/usr/bin/env bash
set -euo pipefail

PAYLOAD=$(cat)
export HOOK_PAYLOAD="$PAYLOAD"

python3 <<'PYEOF'
import json
import os
import shlex
import sys

try:
    payload = json.loads(os.environ["HOOK_PAYLOAD"])
except Exception:
    print("{}")
    sys.exit(0)

command = payload.get("tool_input", {}).get("command", "")
if not command or "git" not in command:
    print("{}")
    sys.exit(0)

try:
    tokens = shlex.split(command)
except ValueError:
    print("{}")
    sys.exit(0)

violations = []
index = 0
while index < len(tokens):
    if tokens[index] == "git" or tokens[index].endswith("/git"):
        argument = index + 1
        while argument < len(tokens) and tokens[argument] not in ("&&", "||", ";", "|"):
            token = tokens[argument]
            if token in ("--no-verify", "--no-gpg-sign"):
                violations.append(token)
            elif token == "-c" and argument + 1 < len(tokens):
                setting = tokens[argument + 1].replace(" ", "").lower()
                if setting.startswith("commit.gpgsign=false"):
                    violations.append(f"-c {tokens[argument + 1]}")
            argument += 1
        index = argument
    else:
        index += 1

if not violations:
    print("{}")
    sys.exit(0)

reason = (
    "Blocked: this git command bypasses commit guardrails via "
    + ", ".join(sorted(set(violations)))
    + ". Remove the bypass flags and fix the underlying issue."
)
print(json.dumps({
    "decision": "block",
    "reason": reason,
    "hookSpecificOutput": {"hookEventName": "PreToolUse"},
}))
PYEOF
