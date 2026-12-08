-- renders markdown right in the buffer (headings, tables, code blocks, checkboxes);
-- the raw text comes back on the cursor line. :RenderMarkdown toggle
return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown' },
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
  opts = {},
}
