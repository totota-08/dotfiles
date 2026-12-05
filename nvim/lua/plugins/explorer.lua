-- 左のエクスプローラー（snacks explorer）
-- P でプレビューしたとき、サイドバーの下の小さな枠ではなく、
-- ファイルを開いている場所（右側のエディタ）に表示する。もう一度 P で元に戻る
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          layout = {
            preset = "sidebar",
            preview = { enabled = false, main = true },
          },
        },
      },
    },
  },
}
