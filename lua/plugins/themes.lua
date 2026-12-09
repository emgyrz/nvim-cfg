-- not loaded at startup; available via :colorscheme kanagawa / Snacks.picker.colorschemes()
local kanagawa = {
  "rebelot/kanagawa.nvim",
  lazy = true,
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
  end,
}


local gruvbox = {
  "ellisonleao/gruvbox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("gruvbox").setup({
      contrast = "hard", -- "hard" | "" (medium) | "soft"
    })
    vim.o.background = "light" -- "dark" for the dark gruvbox
    vim.cmd([[colorscheme gruvbox]])
  end,
}


-- not loaded at startup; variants: nightfox, dayfox (light), dawnfox (light, softer),
-- duskfox, nordfox, terafox, carbonfox — :colorscheme dayfox or Snacks.picker.colorschemes()
local nightfox = {
  "EdenEast/nightfox.nvim",
  lazy = true,
}


return {
  gruvbox,
  kanagawa,
  nightfox,
}
