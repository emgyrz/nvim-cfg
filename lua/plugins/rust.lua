-- a function, so it runs when rust-analyzer starts and blink.cmp is already loaded
vim.g.rustaceanvim = function() return {

  tools = {
  },

  server = {
    capabilities = require('blink.cmp').get_lsp_capabilities(),

    -- the common LSP keymaps come from the LspAttach autocmd in lsp.lua; these override two of them
    on_attach = function(_client, bufnr)

      vim.keymap.set(
        "n",
        "<F4>",
        function()
          vim.cmd.RustLsp('codeAction') -- supports rust-analyzer's grouping
        end,
        { silent = false, buffer = bufnr }
      )
      vim.keymap.set(
        "n",
        "K",  -- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
        function()
          vim.cmd.RustLsp({'hover', 'actions'})
        end,
        { silent = true, buffer = bufnr }
      )

    end,
    default_settings = {
      -- rust-analyzer language server configuration
      ['rust-analyzer'] = {
      },
    },
  },
  -- DAP configuration
  dap = {
  },
} end




return {
  'mrcjkb/rustaceanvim',
  version = '^9',
  lazy = false,
}
