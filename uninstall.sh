#!/usr/bin/env bash
# Removes the mint-backup command from ~/.local/bin
set -euo pipefail
rm -f "$HOME/.local/bin/mint-backup"
echo "Removed: $HOME/.local/bin/mint-backup"
