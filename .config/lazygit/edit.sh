#!/usr/bin/env bash
# Editor wrapper for Lazygit: prefer Zed, fall back to nano.

file="$1"
line="${2:-}"

# Prefer Zed for full edits; fall back to configured editor or nano.
if command -v zed >/dev/null 2>&1; then
	editor=(zed --wait)
elif [ -n "${VISUAL:-}" ]; then
	# shellcheck disable=SC2206
	editor=(${VISUAL})
elif [ -n "${EDITOR:-}" ]; then
	# shellcheck disable=SC2206
	editor=(${EDITOR})
else
	editor=(nano)
fi

cmd="${editor[0]}"
if [ -n "$line" ]; then
	case "$cmd" in
	nano|vi|vim|nvim)
		exec "${editor[@]}" "+$line" "$file"
		;;
	zed|code|codium|code-oss)
		exec "${editor[@]}" "$file:$line"
		;;
	*)
		exec "${editor[@]}" "$file"
		;;
	esac
else
	exec "${editor[@]}" "$file"
fi
