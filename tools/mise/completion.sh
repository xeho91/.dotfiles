#!/usr/bin/env bash

set -euo pipefail
umask 077

target="${1:?Usage: completion.sh TARGET COMMAND [ARG ...]}"
shift
(($#)) || {
	printf 'Usage: %s TARGET COMMAND [ARG ...]\n' "$0" >&2
	exit 2
}

mkdir -p "$(dirname "$target")"
tmp="$(mktemp "$target.tmp.XXXXXX")"
trap 'rm -f "$tmp"' EXIT

printf '[ mise completion ] Generating: %s\n' "$target"
"$@" >"$tmp"
mv "$tmp" "$target"
