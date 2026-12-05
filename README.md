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

```sh
~/dev/dotfiles/sync.sh
```

`~/.config/` の中身をここにコピーして、コミットと push までやる。

## 別の Mac で使う・元に戻す

```sh
git clone https://github.com/totota-08/dotfiles ~/dev/dotfiles
cp -R ~/dev/dotfiles/wezterm ~/.config/wezterm
cp -R ~/dev/dotfiles/nvim ~/.config/nvim
cp ~/dev/dotfiles/starship/starship.toml ~/.config/starship.toml
cp -R ~/dev/dotfiles/yabai/scripts ~/.config/yabai
cp ~/dev/dotfiles/yabai/yabairc ~/.yabairc
cp ~/dev/dotfiles/skhd/skhdrc ~/.skhdrc
```

必要なもの: WezTerm、yabai、skhd、jq、Neovim 0.11 以上、Starship、tree-sitter-cli、lazygit、ripgrep、fd、フォント PlemolJP35 Console NF

## キー操作の場所

- WezTerm: `wezterm/wezterm.lua` の `config.keys` と `config.key_tables`
- nvim: LazyVim の標準のまま（追加するなら `nvim/lua/config/keymaps.lua`）
- ウィンドウ操作: `skhd/skhdrc`（⌥/ で一覧が出る）

## メモ

- WezTerm のペイン操作は Leader 方式（`⌃Q` → `d` 下に分割 / `r` 右に分割 / `hjkl` 移動）
- 背景画像は `wezterm/media/starry-mountain-rosepine.jpg`（元の写真をぼかして Rosé Pine の色に染めたもの）。元の写真とぼかしただけの版も同じフォルダにある
- nvim は `sudo nvim` で開くと何も保存しない（以前 `~/.local/state/nvim` が root 所有になって壊れたため）
- nvim のカーソルの残像は smear-cursor.nvim。WezTerm は自作シェーダーを使えないので nvim の中だけ
- skhd が ⌥←/→ を使っているので、WezTerm の中で ⌥←/→ の単語ジャンプは効かない
