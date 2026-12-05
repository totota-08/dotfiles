#!/usr/bin/env bash
# yabai キーバインド チートシート (alt + / で表示)
osascript <<'APPLESCRIPT'
display dialog "◆ 移動系はぜんぶ hjkl（矢印キーも同じ）

  alt            + h j k l   フォーカス移動
  shift+alt      + h j k l   ウィンドウを動かす
  ctrl +alt      + h j k l   リサイズ
  ctrl+shift+alt + h j k l   warp（挿し直し）

  ← h   ↓ j   ↑ k   → l

◆ ウィンドウ
  alt+tab         直前のウィンドウ
  shift+alt+tab   スペース内を巡回
  alt+f           最大化トグル(zoom)
  shift+alt+f     ネイティブ全画面
  alt+t           フロート⇔タイル
  alt+c           中央に配置
  alt+m           画面いっぱい
  alt+e           分割方向を反転
  alt+r           レイアウト90°回転
  shift+alt+0     サイズ均等化
  alt+s           常に最前面(sticky)
  shift+alt+q     ウィンドウを閉じる

◆ スペース
  alt+1〜4        スペース切替
  shift+alt+1〜4  ウィンドウを移動＋追従

◆ その他
  alt+return      iTerm2を開く
  alt+/           このチートシート
  ctrl+alt+r      yabai再起動
  ctrl+alt+s      skhd再読込" with title "yabai cheatsheet" buttons {"OK"} default button "OK"
APPLESCRIPT
