#!/bin/bash
set -euo pipefail

DIFF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PYTHON_BIN=""
for CANDIDATE in \
  "$DIFF_DIR/../photoguard/.venv311/bin/python" \
  "$DIFF_DIR/.venv311/bin/python" \
  "$DIFF_DIR/../.venv311/bin/python"; do
  if [ -x "$CANDIDATE" ]; then
    PYTHON_BIN="$CANDIDATE"
    break
  fi
done

if [ -z "$PYTHON_BIN" ]; then
  echo "Python 3.11 environment not found. From the Ai based folder, run:"
  echo "  python3.11 -m venv photoguard/.venv311"
  echo "  photoguard/.venv311/bin/pip install -r OGphotoguard/requirements.txt"
  exit 1
fi

for CACHE_CANDIDATE in \
  "$DIFF_DIR/../photoguard/.cache/huggingface" \
  "$DIFF_DIR/.cache/huggingface" \
  "$DIFF_DIR/../.cache/huggingface"; do
  if [ -d "$CACHE_CANDIDATE" ]; then
    export HF_HOME="$CACHE_CANDIDATE"
    break
  fi
done
export HF_HOME="${HF_HOME:-$DIFF_DIR/.cache/huggingface}"
export MPLCONFIGDIR="${MPLCONFIGDIR:-$DIFF_DIR/.cache/matplotlib}"
export PHOTOGUARD_PORT="${PHOTOGUARD_PORT:-7862}"

cd "$DIFF_DIR/demo"
exec "$PYTHON_BIN" app.py
