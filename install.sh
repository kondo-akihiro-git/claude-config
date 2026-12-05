#!/bin/sh
# 共通設定を ~/.claude にリンクする（ローカルPC用）。クラウド用は各リポジトリに CLAUDE.md と .claude/skills をコピー。
# 既存の実ファイル／実ディレクトリは .bak.<時刻> に退避してから置き換える（上書きで消さない）。
set -eu
D=$(cd "$(dirname "$0")" && pwd)
mkdir -p ~/.claude/skills

link() { # $1: リンク元, $2: リンク先
	if [ -e "$2" ] && [ ! -L "$2" ]; then
		mv "$2" "$2.bak.$(date +%s)"
		echo "backup: $2"
	fi
	ln -sfn "$1" "$2"
	echo "link: $2 -> $1"
}

link "$D/CLAUDE.md" ~/.claude/CLAUDE.md
for s in "$D"/.claude/skills/*/; do
	[ -d "$s" ] || continue
	n=$(basename "$s")
	link "${s%/}" ~/.claude/skills/"$n"
done
