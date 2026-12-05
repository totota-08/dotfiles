-- 配色: Rosé Pine（WezTerm・Starship とそろえる）
-- 背景を塗らずに、WezTerm の背景画像を透かして見せる
return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = {
      variant = "main",
      dark_variant = "main",
      styles = { transparency = true },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "rose-pine" } },
}
