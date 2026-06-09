-- config/lua/core/lsp.lua
vim.lsp.config.rust_analyzer = {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", ".git" },
}

if vim.fn.executable("rust-analyzer") == 1 then
  vim.lsp.enable("rust_analyzer")
end

-- 競合していた補完設定を削除し、キーマップのみを残す
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local bufnr = event.buf
    local fzf = require("fzf-lua")
    local opts = { buffer = bufnr }
    vim.keymap.set("n", "gd", fzf.lsp_definitions, opts)
    vim.keymap.set("n", "gr", fzf.lsp_references, opts)
    vim.keymap.set("n", "gi", fzf.lsp_implementations, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  end,
})