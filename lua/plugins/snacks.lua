local function picker(name, opts)
  return function() Snacks.picker[name](opts) end
end

local function terminal()
  Snacks.terminal.toggle(nil, {
    win = {
      keys = {
        hide_slash = { '<C-/>', 'hide', mode = { 'n', 't' }, desc = 'Terminal: hide' },
        hide_underscore = { '<C-_>', 'hide', mode = { 'n', 't' }, desc = 'which_key_ignore' },
      },
    },
  })
end

-- picker actions carried over from the old telescope config
local actions = {
  -- `p`: put the unnamed register into the search field
  paste_to_prompt = function(p)
    p.input:set(vim.fn.getreg('"'))
  end,
  -- `<c-y>`: copy the file path of the item (also to the clipboard if 'clipboard' uses it)
  copy_path = function(_, item)
    if not (item and item.file) then return end
    vim.fn.setreg('"', item.file)
    local cb = vim.opt.clipboard:get()
    if vim.tbl_contains(cb, 'unnamed') then vim.fn.setreg('*', item.file) end
    if vim.tbl_contains(cb, 'unnamedplus') then vim.fn.setreg('+', item.file) end
    vim.notify(item.file, vim.log.levels.INFO, { title = 'Copied path' })
  end,
}

return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,

  opts = {
    bigfile = { enabled = true }, -- turn off heavy features (LSP, treesitter) on huge files
    quickfile = { enabled = true }, -- render the file before plugins load on `nvim file`
    indent = { enabled = true }, -- indent guides + current scope
    input = { enabled = true }, -- nicer vim.ui.input (e.g. LSP rename)
    notifier = { enabled = true }, -- vim.notify as toasts; history: <leader>fn
    words = { enabled = true }, -- highlight LSP references of the word under cursor; ]] / [[ are aerial's, so no jumps
    scroll = { enabled = true }, -- smooth scrolling (<C-d>/<C-u>, gg/G, search jumps)
    statuscolumn = { enabled = true }, -- marks/diagnostics left of the numbers, folds and git signs right

    picker = {
      enabled = true,
      ui_select = true, -- replaces telescope-ui-select (code actions etc.)
      actions = actions,
      layout = { layout = { width = 0.95 } },
      formatters = { file = { filename_first = true } },
      win = {
        list = {
          keys = {
            ['p'] = 'paste_to_prompt',
            ['<c-y>'] = 'copy_path',
          },
        },
      },
      sources = {
        -- these open with focus on the list (telescope's initial_mode = 'normal')
        buffers = {
          focus = 'list',
          win = {
            input = { keys = { ['<c-d>'] = { 'bufdelete', mode = { 'n', 'i' } } } },
            list = { keys = { ['<c-d>'] = 'bufdelete' } },
          },
        },
        recent = { focus = 'list', filter = { cwd = true } },
        git_status = { focus = 'list' },
        lsp_references = { focus = 'list' },
        lsp_implementations = { focus = 'list' },
      },
    },
  },

  keys = {
    -- buffers + recent + project files in one list, frequently used ones first
    { '<leader><leader>', picker('smart'), desc = 'Picker: smart (buffers, recent, files)' },
    { '<leader>ff', picker('files'), desc = 'Picker: find files' },
    { '<leader>fg', picker('grep'), desc = 'Picker: live grep' },
    { '<leader>fb', picker('buffers'), desc = 'Picker: buffers' },
    { '<leader>fh', picker('help'), desc = 'Picker: help tags' },
    { '<leader>fe', picker('recent'), desc = 'Picker: recent files (cwd)' },
    { '<leader>fc', picker('git_status'), desc = 'Picker: git status' },
    { '<leader>fr', picker('resume'), desc = 'Picker: resume' },
    { '<leader>fk', picker('keymaps'), desc = 'Picker: keymaps' },
    { '<leader>fd', picker('diagnostics'), desc = 'Picker: diagnostics' },
    { '<leader>fn', picker('notifications'), desc = 'Picker: notification history' },
    { '<leader>fp', '<Cmd>AutoSession search<CR>', desc = 'Picker: sessions' },
    { '<leader>hl', picker('git_diff'), desc = 'Picker: git diff hunks' },
    -- terminal: <C-/> opens/hides it (terminals send <C-/> as <C-_>, so map both). The keys to
    -- hide it from inside are set on this terminal only: Claude uses <C-_> for undo
    { '<C-/>', function() terminal() end, desc = 'Terminal: toggle' },
    { '<C-_>', function() terminal() end, desc = 'which_key_ignore' },
  },
}
