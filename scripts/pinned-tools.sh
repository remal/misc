#!/usr/bin/env bash
# Resolves the runner for tools pinned in .tool-versions (tflint).
# Sourced, never executed: defines "install_pinned_tools" and
# "run_pinned_tool". mise doesn't put installed tools on PATH by itself
# (unlike asdf's shims), so its calls go through "mise exec --" explicitly.
# asdf users need the plugins added once: asdf plugin add tflint

if command -v mise > /dev/null 2>&1; then
  install_pinned_tools() { mise install; }
  run_pinned_tool() { mise exec -- "$@"; }
elif command -v asdf > /dev/null 2>&1; then
  install_pinned_tools() { asdf install; }
  run_pinned_tool() { "$@"; }
else
  echo "pinned-tools.sh: 'mise' or 'asdf' is required but neither was found on PATH" >&2
  exit 1
fi
