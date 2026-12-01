#!/usr/bin/env bash
# Scaffold a day in the language of your choice.
# Usage: scaffolders/new.sh <lang> <year> <day>
# Dispatches to scaffolders/<lang>.sh
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

available() {
  for f in "$DIR"/*.sh; do
    name="$(basename "$f" .sh)"
    [[ "$name" == "new" || "$name" == "lib" ]] || printf '%s ' "$name"
  done
}

LANG_NAME="${1:-}"
if [[ -z "$LANG_NAME" || ! -x "$DIR/$LANG_NAME.sh" || "$LANG_NAME" == "new" || "$LANG_NAME" == "lib" ]]; then
  echo "Usage: $0 <lang> <year> <day>" >&2
  echo "Available languages: $(available)" >&2
  exit 1
fi
shift

exec "$DIR/$LANG_NAME.sh" "$@"
