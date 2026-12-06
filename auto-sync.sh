#!/usr/bin/env bash
# auto-sync.sh — 設定ファイルが保存されたら launchd が呼ぶ（30分おきにも念のため実行）
#   続けて何回か保存しても1回のコミットにまとめるため、少し待ってから sync.sh を動かす
#   失敗したときだけ Mac の通知を出す（同じ失敗は1回だけ）
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
cd "$(dirname "$0")"
sleep "${DOTFILES_SYNC_DELAY:-30}"

last_err="$HOME/Library/Logs/dotfiles-sync.lasterror"
if out=$(./sync.sh 2>&1); then
  rm -f "$last_err"
  [ "$out" = "変更なし" ] || echo "$(date '+%F %T') $out"
else
  msg=$(printf '%s\n' "$out" | tail -1 | tr -d '"\\')
  echo "$(date '+%F %T') 失敗: $out"
  if [ "$msg" != "$(cat "$last_err" 2>/dev/null)" ]; then
    printf '%s' "$msg" > "$last_err"
    osascript -e "display notification \"$msg\" with title \"dotfiles の自動同期に失敗\""
  fi
  exit 1
fi
