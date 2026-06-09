-- config/lua/core/minuet.lua
require("minuet").setup({
  provider = "openai_fim_compatible",
  request_timeout = 30,
  provider_options = {
    openai_fim_compatible = {
      api_key = "TERM",
      name = "Ollama",
      end_point = "http://192.168.0.230:11434/v1/completions",
      model = "qwen3-coder:30b",
      stream = true,
      optional = {
        max_tokens = 512,
        top_p = 0.9,
      },
    },
  },
  -- インライン補完（ゴーストテキスト）の挙動設定
  virtualtext = {
    auto_trigger_ft = { "*" }, -- すべてのファイルタイプで自動トリガー
    keymap = {
      accept = "<A-y>",        -- Alt + y で確定
      accept_line = "<A-l>",   -- Alt + l で1行だけ確定
      prev = "<A-[>",
      next = "<A-]>",
      dismiss = "<A-e>",
    },
  },
})
