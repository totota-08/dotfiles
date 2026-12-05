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
if git diff --cached --quiet; then
  echo "変更なし"
  exit 0
fi
git commit -q -m "設定を同期 $(date '+%Y-%m-%d %H:%M')"
[ "${1:-}" = "--no-push" ] || git push -q
git log -1 --oneline
