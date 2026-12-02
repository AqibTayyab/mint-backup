#!/usr/bin/env bash
# Installs mint-backup into ~/.local/bin
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.local/bin"
install -m 755 "$HERE/mint-backup" "$HOME/.local/bin/mint-backup"
echo "Installed: $HOME/.local/bin/mint-backup"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "NOTE: ~/.local/bin is not in your PATH yet. Log out and back in, or run: source ~/.profile";;
esac
