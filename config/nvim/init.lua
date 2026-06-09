-- プラグインのダウンロードを一番最初に実行
require("plugins.setup")

-- config/init.lua
require("core.options")
require("core.color")
require("core.clipboard")

-- 各プラグインの設定を読み込み
require("plugins.oil")
require("plugins.fzf")
require("plugins.blink")
require("plugins.minuet")

-- 最後にLSPの起動とキーマップを設定
require("core.lsp")
