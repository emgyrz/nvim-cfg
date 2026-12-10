-- Motion training, both on from the start:
--  * hardtime: blocks repeated hjkl/arrows and hints a better motion (`5j`, `w`, `}`…);
--  * precognition: virtual-text hints where w/b/e/^/$ and {/} would land.
return {
  {
    'm4xshen/hardtime.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {},
    keys = {
      { '<leader>uh', '<cmd>Hardtime toggle<cr>', desc = 'Hardtime: toggle' },
    },
  },
  {
    'tris203/precognition.nvim',
    event = 'VeryLazy',
    opts = {},
    keys = {
      { '<leader>up', function() require('precognition').toggle() end, desc = 'Precognition: toggle hints' },
    },
  },
}
