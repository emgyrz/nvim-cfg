-- installs (and keeps updated) the Mason packages this config relies on
return {
  'WhoIsSethDaniel/mason-tool-installer.nvim',
  dependencies = { 'mason-org/mason.nvim' },
  opts = {
    ensure_installed = {
      -- LSP servers enabled in lsp.lua (rust-analyzer comes from rustup)
      'lua-language-server',
      'clangd',
      'typescript-language-server',
      'eslint-lsp',
      'css-lsp',
      'emmet-ls',
      -- debug adapters: dap.lua (JS/TS) and rustaceanvim (Rust)
      'js-debug-adapter',
      'codelldb',
    },
  },
}
