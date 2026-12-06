#!/usr/bin/env bash
# sync.sh — 今使っている設定をこのリポジトリにコピーして、GitHub に上げる
#   使い方: ~/dev/dotfiles/sync.sh            コピー → コミット → push
#           ~/dev/dotfiles/sync.sh --no-push  コピー → コミットだけ
set -euo pipefail
cd "$(dirname "$0")"

# 元の設定が見つからないときは止める（--delete で中身を消してしまわないように）
for src in ~/.config/wezterm ~/.config/nvim ~/.config/starship.toml \
           ~/.config/yabai ~/.yabairc ~/.skhdrc; do
  [ -e "$src" ] || { echo "見つからない: $src" >&2; exit 1; }
done

rsync -a --delete --exclude '.DS_Store' ~/.config/wezterm/ wezterm/
rsync -a --delete --exclude '.DS_Store' ~/.config/nvim/ nvim/
mkdir -p starship
cp ~/.config/starship.toml starship/starship.toml
mkdir -p yabai skhd
rsync -a --delete --exclude '.DS_Store' ~/.config/yabai/ yabai/scripts/
cp ~/.yabairc yabai/yabairc
cp ~/.skhdrc skhd/skhdrc

git add -A
if ! git diff --cached --quiet; then
  # 増えた行に秘密情報（APIキー・トークン・パスワード）っぽいものがあれば上げない
  if git diff --cached -U0 | grep '^+' | grep -v '^+++' \
     | grep -Eiq '(api[_-]?key|secret|token|passw(or)?d)[[:space:]]*[=:]|sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}'; then
    git reset -q
    echo "秘密情報っぽい行があるので上げなかった（~/dev/dotfiles で git diff を確認）" >&2
    exit 2
  fi
  git commit -q -m "設定を同期 $(date '+%Y-%m-%d %H:%M')"
fi

[ "${1:-}" = "--no-push" ] && { git log -1 --oneline; exit 0; }
# まだ上げていないコミットがあれば push（前回ネットが無くて失敗した分もここで上がる）
if [ -n "$(git log --oneline '@{u}..HEAD')" ]; then
  git push -q
  git log -1 --oneline
else
  echo "変更なし"
fi
