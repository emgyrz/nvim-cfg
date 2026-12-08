-- a function, so it runs when rust-analyzer starts and cmp_nvim_lsp is already loaded
vim.g.rustaceanvim = function() return {

  tools = {
  },

  server = {
    -- since v6 rustaceanvim no longer adds nvim-cmp's capabilities by itself
    capabilities = require('cmp_nvim_lsp').default_capabilities(),

    on_attach = function(_client, bufnr)

      require('../config/lsp_keys')(bufnr)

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
