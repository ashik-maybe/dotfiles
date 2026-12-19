#!/usr/bin/env bash
# Editor wrapper for Lazygit: prefer $VISUAL/$EDITOR, else nano.

file="$1"
line="${2:-}"

editor="${VISUAL:-${EDITOR:-nano}}"

if [ -n "$line" ]; then
	case "$editor" in
	nano)
		exec nano "+$line" "$file"
		;;
	vi | vim | nvim)
		exec "$editor" "+$line" "$file"
		;;
	zed | code | codium | code-oss)
		exec "$editor" "$file:$line"
		;;
	*)
		exec "$editor" "$file"
		;;
	esac
else
	exec "$editor" "$file"
fi
