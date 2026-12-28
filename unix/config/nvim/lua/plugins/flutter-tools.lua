return {
  "nvim-flutter/flutter-tools.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = true, -- Without this, the :Flutter commands and hot reload on save are missing
}
