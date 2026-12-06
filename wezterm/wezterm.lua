-- ~/.config/wezterm/wezterm.lua
-- WezTerm設定ピッカーで選んだ内容から生成（2026-12-05）
-- 選択ページ: https://claude.ai/artifact/SmfSD4thvLCCUf3Uy8p1LV
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

local function project_dirs()
  local choices = {}
  for _, base in ipairs { wezterm.home_dir .. '/dev', wezterm.home_dir .. '/work' } do
    for _, git in ipairs(wezterm.glob(base .. '/*/.git')) do
      local dir = git:sub(1, -6)
      table.insert(choices, { id = dir, label = '~' .. dir:sub(#wezterm.home_dir + 1) })
    end
  end
  return choices
end

-- ===== 基本の土台 =====
-- 保存したら即反映
config.automatically_reload_config = true

-- 日本語入力を有効にする
config.use_ime = true

-- 文字サイズを変えてもウィンドウは動かさない（yabai のタイル配置を崩さない）
config.adjust_window_size_when_changing_font_size = false

-- 遡れる行数を 20,000 行に
config.scrollback_lines = 20000

-- ビープ音を消して、カーソルが光る通知に
config.audible_bell = 'Disabled'
config.visual_bell = {
  fade_in_function = 'EaseIn',
  fade_in_duration_ms = 150,
  fade_out_function = 'EaseOut',
  fade_out_duration_ms = 150,
  target = 'CursorColor',
}

-- ===== 配色 =====
-- Rosé Pine（2026-12-05 Tokyo Night から変更）
-- 背景画像が暗いので、macOS がライトモードでも暗い配色のまま
config.color_scheme = 'rose-pine'
config.colors = {
  -- 組み込みの rose-pine は選択範囲が背景と同じ色で見えないので、明るくする
  selection_bg = '#403d52',
  selection_fg = '#e0def4',
  -- 下のタブバー
  tab_bar = {
    background = '#191724',
    active_tab = { bg_color = '#c4a7e7', fg_color = '#191724' },
    inactive_tab = { bg_color = '#1f1d2e', fg_color = '#908caa' },
    inactive_tab_hover = { bg_color = '#26233a', fg_color = '#e0def4' },
  },
}

-- ===== フォント =====
config.font = wezterm.font_with_fallback {
  'PlemolJP35 Console NF',
  'JetBrainsMono Nerd Font',
}
config.font_size = 12.0

-- ===== 透過・ぼかし =====
config.window_background_opacity = 0.85
config.macos_window_background_blur = 20

-- 背景に画像を敷く（霧の夜の森）
-- 画像は ~/.config/wezterm/media/ に置く。ここに書いた画像があるときだけ有効。無いあいだは上の透過・ぼかしが効く
-- misty-forest-night.jpg は Pexels の無料写真（Filip Kvasnak「Misty Nighttime Forest Under a Starry Sky in Slovakia」）
--   https://www.pexels.com/photo/29836423/
-- 紫の雲に戻すなら purple-clouds.jpg（ぼかし版は purple-clouds-blur.jpg）
-- 星空と山に戻すなら starry-mountain-rosepine.jpg にして brightness を 1.0 に
local bg_image = wezterm.config_dir .. '/media/misty-forest-night.jpg'
local bg_file = io.open(bg_image, 'r')
if bg_file then
  bg_file:close()
  config.background = {
    {
      source = { File = bg_image },
      -- 文字が読みにくければ下げる（0.3 など）、画像をもっと見せたければ上げる（0.6 など）
      hsb = { brightness = 0.4 },
      opacity = 0.9,
      -- ペインを切り替えても画像が動かないように固定、中央合わせ
      attachment = 'Fixed',
      horizontal_align = 'Center',
      vertical_align = 'Middle',
    },
  }
end

-- ===== ウィンドウ =====
-- 閉じる・最小化ボタンをタブバーに入れる
config.window_decorations = 'RESIZE|INTEGRATED_BUTTONS'

-- 内側に少し余白
config.window_padding = { left = 10, right = 10, top = 8, bottom = 6 }

-- 使っていないペインを暗くする
config.inactive_pane_hsb = { saturation = 0.9, brightness = 0.6 }

-- WebGPU で 120fps 描画
config.front_end = 'WebGpu'
config.max_fps = 120

-- ===== カーソル =====
-- 点滅する縦棒
config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate = 650
config.cursor_blink_ease_in = 'EaseOut'
config.cursor_blink_ease_out = 'EaseOut'

-- ===== タブバー =====
-- レトロ（フラット）
config.use_fancy_tab_bar = false
config.tab_max_width = 24

-- タブを閉じたら、直前に見ていたタブに戻る
config.switch_to_last_active_tab_when_closing_tab = true

-- タブバーの「＋」ボタンを消す（新しいタブは ⌘T）
config.show_new_tab_button_in_tab_bar = false

-- タブバーを下に置く
config.tab_bar_at_bottom = true

-- ===== Leader キー =====
-- Ctrl + Q（押してから2秒以内に次のキー）
config.leader = { key = 'q', mods = 'CTRL', timeout_milliseconds = 2000 }

-- ===== キー（標準のキー操作に追加） =====
config.keys = {
  -- 画面分割: Leader → d 上下 / r 左右 / hjkl 移動 / z 最大化 / x 閉じる
  { key = 'd', mods = 'LEADER', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
  { key = 'r', mods = 'LEADER', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },
  { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
  { key = 'x', mods = 'LEADER', action = act.CloseCurrentPane { confirm = true } },

  -- リサイズモード（Leader → s のあと hjkl を連打、Esc / Enter で抜ける）
  { key = 's', mods = 'LEADER', action = act.ActivateKeyTable { name = 'resize_pane', one_shot = false } },

  -- コピーモード（Leader → [ ）
  { key = '[', mods = 'LEADER', action = act.ActivateCopyMode },

  -- 画面の URL を選んで開く（⌘⌃U）
  {
    key = 'u',
    mods = 'CMD|CTRL',
    action = act.QuickSelectArgs {
      label = 'open url',
      patterns = { [[https?://\S+]] },
      action = wezterm.action_callback(function(window, pane)
        local url = window:get_selection_text_for_pane(pane)
        wezterm.open_with(url)
      end),
    },
  },

  -- ⌥← / ⌥→ で単語ごとに移動
  { key = 'LeftArrow', mods = 'OPT', action = act.SendString '\x1bb' },
  { key = 'RightArrow', mods = 'OPT', action = act.SendString '\x1bf' },

  -- ⌘, で設定ファイルを VS Code で開く
  {
    key = ',',
    mods = 'CMD',
    action = wezterm.action_callback(function()
      wezterm.background_child_process { 'open', '-a', 'Visual Studio Code', wezterm.config_file }
    end),
  },

  -- Leader → p でプロジェクト（~/dev, ~/work の git リポジトリ）を選んで部屋を開く
  {
    key = 'p',
    mods = 'LEADER',
    action = wezterm.action_callback(function(window, pane)
      window:perform_action(act.InputSelector {
        title = 'プロジェクトを選ぶ',
        choices = project_dirs(),
        fuzzy = true,
        action = wezterm.action_callback(function(win, p, id, label)
          if id then
            win:perform_action(act.SwitchToWorkspace { name = label, spawn = { cwd = id } }, p)
          end
        end),
      }, pane)
    end),
  },
}

config.key_tables = {
  resize_pane = {
    { key = 'h', action = act.AdjustPaneSize { 'Left', 2 } },
    { key = 'j', action = act.AdjustPaneSize { 'Down', 2 } },
    { key = 'k', action = act.AdjustPaneSize { 'Up', 2 } },
    { key = 'l', action = act.AdjustPaneSize { 'Right', 2 } },
    { key = 'Escape', action = 'PopKeyTable' },
    { key = 'Enter', action = 'PopKeyTable' },
  },
}

-- ===== マウス =====
config.mouse_bindings = {
  -- リンクは ⌘クリックのときだけ開く
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'NONE',
    action = act.CompleteSelection 'ClipboardAndPrimarySelection',
  },
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'CMD',
    action = act.OpenLinkAtMouseCursor,
  },
  {
    event = { Down = { streak = 1, button = 'Left' } },
    mods = 'CMD',
    action = act.Nop,
  },

  -- 右クリックで貼り付け
  {
    event = { Down = { streak = 1, button = 'Right' } },
    mods = 'NONE',
    action = act.PasteFrom 'Clipboard',
  },
}

-- ===== ステータス表示（タブバーの右端） =====
-- モード・Leader・ワークスペース・時刻
wezterm.on('update-status', function(window, _)
  local parts = {}
  local table_name = window:active_key_table()
  if table_name then
    table.insert(parts, 'MODE ' .. table_name)
  end
  if window:leader_is_active() then
    table.insert(parts, 'LEADER')
  end
  table.insert(parts, window:active_workspace())
  table.insert(parts, wezterm.strftime '%m/%d %H:%M')
  window:set_right_status(wezterm.format {
    { Foreground = { Color = '#c4a7e7' } },
    { Text = ' ' .. table.concat(parts, '  |  ') .. '  ' },
  })
end)

return config
