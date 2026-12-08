return {
  'folke/trouble.nvim',
  cmd = 'Trouble',
  opts = {},
  keys = {
    { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Trouble: diagnostics (project)' },
    { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Trouble: diagnostics (buffer)' },
    { '<leader>xr', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'Trouble: LSP definitions/references' },
    { '<leader>xl', '<cmd>Trouble loclist toggle<cr>', desc = 'Trouble: location list' },
    { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Trouble: quickfix list' },
  },
}
