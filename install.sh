#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Add entries here as: [source_in_repo]=target_path
# Works for both files and directories.
declare -A LINKS=(
  ["$REPO_DIR/.bash_aliases"]="$HOME/.bash_aliases"
  ["$REPO_DIR/.bash_aliases.d"]="$HOME/.bash_aliases.d"
  ["$REPO_DIR/.bashrc"]="$HOME/.bashrc"
)

link_path() {
  local source="$1"
  local target="$2"
  local target_dir

  if [[ ! -e "$source" ]]; then
    echo "Error: source path not found: $source" >&2
    return 1
  fi

  target_dir="$(dirname "$target")"
  mkdir -p "$target_dir"

  # -T treats target as a normal path (not a directory container),
  # which keeps replacement behavior explicit for both files and dirs.
  ln -sfnT "$source" "$target"
  echo "Linked $target -> $source"
}

for source in "${!LINKS[@]}"; do
  link_path "$source" "${LINKS[$source]}"
done
