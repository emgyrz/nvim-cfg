-- VS Code style diffs: side-by-side, with changed characters highlighted inside lines.
-- In the diff view: ]c/[c hunks, ]f/[f files, t inline/side-by-side, gc fold unchanged, g? help, q close
return {
  'esmuellert/codediff.nvim',
  cmd = 'CodeDiff',
  opts = {
    -- ]c on the last hunk of a file goes on to the first hunk of the next file ([c likewise back)
    diff = { cycle_hunks_across_files = true },
  },
  config = function(_, opts)
    require('codediff').setup(opts)
    -- codediff derives its colours from DiffAdd/DiffDelete and updates them on ColorScheme,
    -- but once it was seen keeping colours of a previous (dark) theme under a light one.
    -- Re-derive them whenever a diff view opens, so it always matches the current theme.
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('user_codediff_colors', { clear = true }),
      pattern = 'codediff-explorer',
      callback = function()
        require('codediff.ui.highlights').setup()
      end,
    })
  end,
  keys = {
    { '<leader>hw', '<Cmd>CodeDiff<CR>', desc = 'CodeDiff: review changes' },
    { '<leader>hf', '<Cmd>CodeDiff history %<CR>', desc = 'CodeDiff: history of this file' },
  },
}
