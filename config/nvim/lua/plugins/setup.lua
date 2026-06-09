-- config/lua/plugins/setup.lua
local data_dir = vim.fn.stdpath("data") .. "/site/pack/plugins/opt"

local function ensure_plugin(name, url, build)
  local path = data_dir .. "/" .. name
  -- インストール済みかどうかを判定
  local is_installed = vim.fn.empty(vim.fn.glob(path)) == 0

  if not is_installed then
    print("Installing " .. name .. "...")
    vim.fn.system({ "git", "clone", "--depth", "1", url, path })
  end

  -- 【重要】新規・既存にかかわらず、必ずここでパスを通す（依存関係の解決）
  vim.cmd("packadd " .. name)

  -- 新規インストールの場合のみビルド処理を実行
  if not is_installed then
    if type(build) == "string" then
      print("Building " .. name .. " (Shell)...")
      vim.fn.system({ "sh", "-c", "cd " .. path .. " && " .. build })
    elseif type(build) == "function" then
      print("Building " .. name .. " (Lua)...")
      build()
    end
  end
end

-- 1. カラースキームとUI系
ensure_plugin("tokyonight.nvim", "https://github.com/folke/tokyonight.nvim")
ensure_plugin("nvim-web-devicons", "https://github.com/nvim-tree/nvim-web-devicons")
ensure_plugin("fzf-lua", "https://github.com/ibhagwan/fzf-lua")

-- 2. エディタ補助系
ensure_plugin("mini.pairs", "https://github.com/echasnovski/mini.pairs")
ensure_plugin("oil.nvim", "https://github.com/stevearc/oil.nvim")

-- 3. 補完・AI系（必ず lib -> cmp の順に記述）
ensure_plugin("blink.lib", "https://github.com/saghen/blink.lib")

ensure_plugin("blink.cmp", "https://github.com/saghen/blink.cmp", function()
  require("blink.cmp").build():pwait()
end)

ensure_plugin("plenary.nvim", "https://github.com/nvim-lua/plenary.nvim")
ensure_plugin("minuet-ai.nvim", "https://github.com/milanglacier/minuet-ai.nvim")