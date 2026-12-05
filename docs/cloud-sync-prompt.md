# クラウドセッションへの設定反映手順

対象の順序: このPCのクラウド → 別PCのクラウド → ローカル（ローカルは ./install.sh を実行して反映）

## クラウドセッションに貼り付けるプロンプト
```
次の設定を、この作業リポジトリに反映してください。
- 参照元: https://github.com/kondo-akihiro-git/project-Claude-Config
- 手順: リポジトリ直下の CLAUDE.md をこのリポジトリの CLAUDE.md として配置し、.claude/skills/ 配下の4ディレクトリ（python-development, python-testing, python-debugging, vulnerability-research）を .claude/skills/ にコピーする。
- 既存の CLAUDE.md や skills は内容を確認し、重複や上書きで壊さないこと。
- 完了後は変更をcommitしてpushする（commitメッセージ末尾に Co-Authored-By 行を付ける）。
- 報告は簡潔に。
```

## 注意
- クラウドは毎回環境が新しいため、反映はリポジトリごとに1回必要です。
- 反映後はそのリポジトリを開けば、クラウド側でも同じ設定が使われます。
