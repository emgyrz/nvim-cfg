local utils = require('utils')
local kopts = utils.keymap_opts_gen("LSP")

return function(bufnr)

  vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', kopts("Displays hover information about the symbol under the cursor", bufnr))

  vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', kopts("Jump to the definition", bufnr))

  vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', kopts("Jump to declaration", bufnr))

  vim.keymap.set('n', 'gi', function() Snacks.picker.lsp_implementations() end, kopts("Lists all the implementations for the symbol under the cursor", bufnr))

  vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', kopts("Jumps to the definition of the type symbol", bufnr))

  -- nowait: don't wait for nvim's built-in grn/gra/grr/gri (rename and code action are on <F2>/<F4>)
  vim.keymap.set('n', 'gr', function() Snacks.picker.lsp_references() end, vim.tbl_extend('force', kopts("Lists all the references", bufnr), { nowait = true }))

  -- in insert mode, while typing arguments (gs* is mini.surround)
  vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, kopts("Displays a function's signature information", bufnr))

  vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', kopts("Renames all references to the symbol under the cursor", bufnr))

  vim.keymap.set('n', '<F3>', '<cmd>lua vim.lsp.buf.format()<cr>', kopts("Format current buffer", bufnr))

  vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', kopts("Selects a code action available at the current cursor position", bufnr))

  vim.keymap.set('n', 'gl', '<cmd>lua vim.diagnostic.open_float()<cr>', kopts("Show diagnostics in a floating window", bufnr))

end

