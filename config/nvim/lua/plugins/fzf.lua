-- config/lua/plugins/fzf.lua
local fzf = require("fzf-lua")
fzf.setup({
  winopts = {
    height = 0.85,
    width = 0.80,
    preview = { layout = "vertical" }, -- 縦割りの美しいプレビュー
  },
})

-- キーマップ定義
vim.keymap.set("n", "<leader><leader>", fzf.files, { desc = "ファイル検索" })
vim.keymap.set("n", "<leader>sg", fzf.live_grep, { desc = "ライブGrep" })
vim.keymap.set("n", "<leader>sb", fzf.buffers, { desc = "バッファ一覧" })
vim.keymap.set("n", "<leader>sh", fzf.help_tags, { desc = "ヘルプ検索" })