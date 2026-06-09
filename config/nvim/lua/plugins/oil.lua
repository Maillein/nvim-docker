-- config/lua/plugins/oil.lua
require("oil").setup({
  default_file_explorer = true, -- 標準のエクスプローラを置き換え
})
-- 「-」キーで現在開いているファイルのディレクトリを開く
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "親ディレクトリを開く" })