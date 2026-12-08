-- Cargo.toml: crate versions inline, completion of names/versions/features,
-- code actions (<F4>) and hover (K) through an in-process LSP
return {
  'saecki/crates.nvim',
  event = { 'BufRead Cargo.toml' },
  opts = {
    lsp = {
      enabled = true,
      actions = true,
      completion = true,
      hover = true,
    },
  },
}
