#!/usr/bin/env bash
# win.sh — yabai ウィンドウ操作ヘルパー（タイル/フロート両対応）
#   usage: win.sh <focus|move|resize|warp> <west|south|north|east>
# タイル中のウィンドウは yabai のツリー操作、フロート中のウィンドウは
# ピクセル単位の移動／リサイズにフォールバックする。

set -u

STEP=${YABAI_STEP:-60}     # フロート移動量(px)
RSTEP=${YABAI_RSTEP:-60}   # リサイズ量(px)

action=${1:-}
dir=${2:-}

win=$(yabai -m query --windows --window 2>/dev/null) || exit 0
[ -z "$win" ] && exit 0

floating=$(printf '%s' "$win" | jq -r '."is-floating" // false')

case "$dir" in
  west)  dx=-1; dy=0  ;;
  east)  dx=1;  dy=0  ;;
  north) dx=0;  dy=-1 ;;
  south) dx=0;  dy=1  ;;
  *) exit 1 ;;
esac

case "$action" in
  focus)
    # 隣がなければ隣のディスプレイへ、それも無ければ何もしない
    yabai -m window --focus "$dir" 2>/dev/null \
      || yabai -m display --focus "$dir" 2>/dev/null \
      || true
    ;;

  move)
    if [ "$floating" = "true" ]; then
      yabai -m window --move "rel:$((dx * STEP)):$((dy * STEP))"
    else
      # 隣とスワップ。端なら隣のディスプレイへ送って追従
      yabai -m window --swap "$dir" 2>/dev/null \
        || { yabai -m window --display "$dir" 2>/dev/null && yabai -m display --focus "$dir"; } \
        || true
    fi
    ;;

  warp)
    if [ "$floating" = "true" ]; then
      yabai -m window --move "rel:$((dx * STEP * 3)):$((dy * STEP * 3))"
    else
      yabai -m window --warp "$dir" 2>/dev/null || true
    fi
    ;;

  resize)
    if [ "$floating" = "true" ]; then
      yabai -m window --resize "bottom_right:$((dx * RSTEP)):$((dy * RSTEP))"
    else
      case "$dir" in
        west)  yabai -m window --resize left:-$RSTEP:0 2>/dev/null || yabai -m window --resize right:-$RSTEP:0 2>/dev/null || true ;;
        east)  yabai -m window --resize left:$RSTEP:0  2>/dev/null || yabai -m window --resize right:$RSTEP:0  2>/dev/null || true ;;
        north) yabai -m window --resize top:0:-$RSTEP  2>/dev/null || yabai -m window --resize bottom:0:-$RSTEP 2>/dev/null || true ;;
        south) yabai -m window --resize top:0:$RSTEP   2>/dev/null || yabai -m window --resize bottom:0:$RSTEP  2>/dev/null || true ;;
      esac
    fi
    ;;

  *) exit 1 ;;
esac
