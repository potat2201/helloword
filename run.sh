#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

for candidate in /opt/homebrew/bin/python3 "${HOME}/.local/bin/python3.12" python3; do
  if [[ -x "$candidate" ]] && "$candidate" -c "import tkinter" 2>/dev/null; then
    exec "$candidate" main.py
  fi
done

echo "No Python with working tkinter found." >&2
echo "On macOS, install one with: brew install python-tk" >&2
exit 1
