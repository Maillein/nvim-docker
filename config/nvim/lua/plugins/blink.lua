-- config/lua/plugins/blink.lua
require("blink.cmp").setup({
  keymap = {
    preset = "default",
    ["<C-e>"] = { "show", "show_documentation", "hide_documentation" }, -- IME回避
    ["<CR>"] = { "accept", "fallback" },
    ["<Tab>"] = { "select_next", "fallback" },
    ["<S-Tab>"] = { "select_prev", "fallback" },
  },
  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = "mono",
  },
  sources = {
    -- default = { "lsp", "path", "snippets", "buffer", "minuet" },
    default = { "lsp", "path", "snippets", "buffer" },
    providers = {
      minuet = {
        name = "minuet",
        module = "minuet.blink",
        score_offset = 8,
      },
    },
  },
})
