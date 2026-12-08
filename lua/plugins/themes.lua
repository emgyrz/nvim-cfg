local kanagawa = {
  "rebelot/kanagawa.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("kanagawa").setup({
      colors = {
        theme = {
          -- the sign/number column gets the editor background instead of a separate stripe
          all = { ui = { bg_gutter = "none" } },
        },
      },
    })
    -- variants: kanagawa-wave (default), kanagawa-dragon (darker), kanagawa-lotus (light)
    vim.cmd([[colorscheme kanagawa]])
  end,
}


-- not loaded at startup; still available via :colorscheme gruvbox / Snacks.picker.colorschemes()
local gruvbox = {
  "ellisonleao/gruvbox.nvim",
  lazy = true,
  opts = {},
}


local tokyonight = {
  "folke/tokyonight.nvim",
  lazy = false, -- make sure we load this during startup if it is your main colorscheme
  priority = 1000, -- make sure to load this before all the other start plugins
  config = function()
    -- load the colorscheme here
    vim.cmd([[colorscheme tokyonight-storm]])
    -- vim.cmd([[colorscheme tokyonight-day]])
    -- vim.cmd([[colorscheme tokyonight]])
  end,
}


return {
  kanagawa,
  gruvbox,
}
