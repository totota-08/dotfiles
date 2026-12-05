-- カーソルが動くとき、残像を引いてスーッと移動する（Neovide / Ghostty のカーソルシェーダー風）
-- WezTerm は自作シェーダーを使えないので、nvim の中だけこれで再現する
return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  opts = {
    -- 背景が透明（WezTerm の画像）なので、残像の縁を塗る色を Rosé Pine の背景色に
    transparent_bg_fallback_color = "#191724",
  },
}
