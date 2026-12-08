return {
  'neovim/nvim-lspconfig', -- only supplies the server configs (lsp/*.lua) for vim.lsp.config
  dependencies = { 'saghen/blink.cmp' },

  config = function()
    vim.lsp.config('*', {
      capabilities = require('blink.cmp').get_lsp_capabilities(),
    })

    -- keymaps through LspAttach instead of on_attach, so the servers' own
    -- on_attach from nvim-lspconfig (e.g. eslint's :LspEslintFixAll) is not overwritten
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('user_lsp_keys', { clear = true }),
      callback = function(ev)
        require('config.lsp_keys')(ev.buf)
      end,
    })

    vim.lsp.config('emmet_ls', {
      init_options = {
        html = {
          options = {
            ['bem.enabled'] = true,
          },
        },
      },
    })

    -- vim.lsp.config only describes a server; enable makes nvim start it for matching filetypes.
    -- The servers are installed with :Mason (mason.nvim puts its bin/ into PATH).
    vim.lsp.enable({ 'cssls', 'emmet_ls', 'ts_ls', 'eslint', 'lua_ls', 'clangd' })
  end,
}
