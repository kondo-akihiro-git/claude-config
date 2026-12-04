#!/bin/sh
# 共通設定を ~/.claude にリンクする（ローカルPC用）。クラウド用は各リポジトリに CLAUDE.md と .claude/skills をコピー。
D=$(cd "$(dirname "$0")" && pwd); mkdir -p ~/.claude/skills
ln -sf "$D/CLAUDE.md" ~/.claude/CLAUDE.md
for s in "$D"/.claude/skills/*; do ln -sfn "$s" ~/.claude/skills/$(basename "$s"); done
