-- renders markdown right in the buffer (headings, tables, code blocks, checkboxes);
-- the raw text comes back on the cursor line. Off by default; <leader>um toggles it
return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown' },
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
  opts = { enabled = false },
  keys = {
    { '<leader>um', '<Cmd>RenderMarkdown toggle<CR>', ft = 'markdown', desc = 'Toggle markdown preview' },
  },
}
