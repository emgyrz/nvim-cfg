return {
  'nvim-lualine/lualine.nvim',

  dependencies = {
    'nvim-tree/nvim-web-devicons',
    'stevearc/aerial.nvim',
  },

  config = function()
    require('lualine').setup({
      options = {
        globalstatus = true,
      },
      sections = {
        -- можно удалять
        lualine_c = { "aerial" },
      },
    })
  end,
}
