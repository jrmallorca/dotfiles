return {
  {
    "sainnhe/gruvbox-material",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      vim.g.gruvbox_material_background = "hard" -- same background shade as the status bar
      vim.g.gruvbox_material_transparent_background = 1
      vim.g.gruvbox_material_float_style = "blend"
      vim.cmd("colorscheme gruvbox-material")
    end,
  },
  -- Configure LazyVim to load gruvbox-material
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox-material",
    },
  },
}
