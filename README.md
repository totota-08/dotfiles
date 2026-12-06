# dotfiles

WezTerm・Neovim（LazyVim）・Starship・yabai/skhd（ウィンドウ操作のキー）の設定。配色はすべて Rosé Pine でそろえている。

| このリポジトリ | 実際に使われている場所 |
|---|---|
| `wezterm/` | `~/.config/wezterm/`（背景画像は `wezterm/media/`） |
| `nvim/` | `~/.config/nvim/`（LazyVim） |
| `starship/starship.toml` | `~/.config/starship.toml` |
| `skhd/skhdrc` | `~/.skhdrc`（⌥hjkl などウィンドウ操作のキー） |
| `yabai/yabairc` | `~/.yabairc` |
| `yabai/scripts/` | `~/.config/yabai/`（キーから呼ぶ win.sh と ⌥/ のチートシート） |

ここにあるのはコピー。設定を変えるときは `~/.config/` 側を編集する。

## 設定を変えたあと

何もしなくていい。設定ファイルを保存すると、30秒ほどあとに自動でコミットして push される（`auto-sync.sh` を launchd が呼ぶ。見落とし対策で30分おきにも確認）。

- 失敗したときだけ Mac の通知が出る。記録は `~/Library/Logs/dotfiles-sync.log`
- 増えた行に APIキー・トークン・パスワードっぽいものがあると上げずに止まる
- 今すぐ上げたいときは `~/dev/dotfiles/sync.sh`
- 自動を止める: `launchctl bootout gui/$(id -u)/dev.totota08.dotfiles-sync`

## 別の Mac で使う・元に戻す

```sh
git clone https://github.com/totota-08/dotfiles ~/dev/dotfiles
cp -R ~/dev/dotfiles/wezterm ~/.config/wezterm
cp -R ~/dev/dotfiles/nvim ~/.config/nvim
cp ~/dev/dotfiles/starship/starship.toml ~/.config/starship.toml
cp -R ~/dev/dotfiles/yabai/scripts ~/.config/yabai
cp ~/dev/dotfiles/yabai/yabairc ~/.yabairc
cp ~/dev/dotfiles/skhd/skhdrc ~/.skhdrc
# 自動同期を入れる（ホームのパスが違うなら plist の中を直す）
cp ~/dev/dotfiles/launchd/dev.totota08.dotfiles-sync.plist ~/Library/LaunchAgents/
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/dev.totota08.dotfiles-sync.plist
```

必要なもの: WezTerm、yabai、skhd、jq、Neovim 0.11 以上、Starship、tree-sitter-cli、lazygit、ripgrep、fd、フォント PlemolJP35 Console NF

## キー操作の場所

- WezTerm: `wezterm/wezterm.lua` の `config.keys` と `config.key_tables`
- nvim: LazyVim の標準のまま（追加するなら `nvim/lua/config/keymaps.lua`）
- ウィンドウ操作: `skhd/skhdrc`（⌥/ で一覧が出る）

## メモ

- WezTerm のペイン操作は Leader 方式（`⌃Q` → `d` 下に分割 / `r` 右に分割 / `hjkl` 移動）
- 背景画像は `wezterm/media/misty-forest-night.jpg`（霧の夜の森。Pexels の無料写真、撮影 Filip Kvasnak）。前の紫の雲（`purple-clouds*.jpg`）と星空と山（`starry-mountain-*.jpg`）も同じフォルダにある
- nvim は `sudo nvim` で開くと何も保存しない（以前 `~/.local/state/nvim` が root 所有になって壊れたため）
- nvim のカーソルの残像は smear-cursor.nvim。WezTerm は自作シェーダーを使えないので nvim の中だけ
- skhd が ⌥←/→ を使っているので、WezTerm の中で ⌥←/→ の単語ジャンプは効かない
