-- ~/.config/nvim/init.lua（LazyVim。2026-12-05 導入）
-- 前の自作設定は ~/.config/nvim.bak-20261205 に退避してある

-- sudo nvim で開いたとき（root）は、ホームに root のファイルを作らないよう何も保存しない。
-- 以前これで ~/.local/state/nvim が root のものになって壊れた。LazyVim も読まない。
if (vim.uv or vim.loop).getuid() == 0 then
  vim.opt.shadafile = "NONE"
  vim.opt.swapfile = false
  vim.opt.undofile = false
  vim.opt.number = true
  return
end

-- ~/.cache は外付けSSD（ExtSSD）へのリンク。つながっていないときは ~/.local/cache を使う
if not pcall(vim.fn.mkdir, vim.fn.stdpath("cache"), "p") then
  vim.env.XDG_CACHE_HOME = vim.fn.expand("~/.local/cache")
end

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
