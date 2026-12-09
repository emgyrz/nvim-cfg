return {
  'saghen/blink.cmp',
  version = '1.*', -- release tags ship a prebuilt fuzzy matcher binary

  opts = {
    keymap = {
      preset = 'none',
      ['<C-Space>'] = { 'show', 'show_documentation', 'hide_documentation' },
      ['<C-e>'] = { 'hide', 'fallback' },
      -- accept the selected item, or the first one if nothing is selected yet
      ['<CR>'] = { 'select_and_accept', 'fallback' },
      ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
      ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
      -- arrows move through the menu while it is open, and the cursor otherwise
      ['<Up>'] = { 'select_prev', 'fallback' },
      ['<Down>'] = { 'select_next', 'fallback' },
      ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
      ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
    },

    completion = {
      -- like nvim-cmp with completeopt=noselect: nothing selected until <Tab>
      list = { selection = { preselect = false, auto_insert = true } },
      menu = { border = 'rounded' },
      documentation = { auto_show = true, window = { border = 'rounded' } },
    },

    sources = {
      -- buffer words appear only when the LSP has nothing (lsp's default fallback)
      default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
      providers = {
        lazydev = { name = 'LazyDev', module = 'lazydev.integrations.blink', score_offset = 100 },
      },
    },

    cmdline = {
      completion = {
        -- same as in the buffer: nothing selected until the first <Tab>
        list = { selection = { preselect = false, auto_insert = true } },
        menu = {
          auto_show = function() return vim.fn.getcmdtype() == ':' end,
        },
      },
    },
  },
}
