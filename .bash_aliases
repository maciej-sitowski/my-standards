MY_SETUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ALIASES_DIR="$MY_SETUP_DIR/.bash_aliases.d"

# Keep loading order explicit for predictable overrides.
ALIAS_FILES=(
  "$ALIASES_DIR/generic.sh"
  "$ALIASES_DIR/company.sh"
)

for alias_file in "${ALIAS_FILES[@]}"; do
  if [[ -r "$alias_file" ]]; then
    # shellcheck source=/dev/null
    source "$alias_file"
  else
    echo "Warning: aliases file not found or not readable: $alias_file" >&2
  fi
done

unset MY_SETUP_DIR
unset ALIASES_DIR
unset ALIAS_FILES
unset alias_file