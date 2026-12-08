-- nvim-treesitter on the `main` branch: setup() only takes install_dir,
-- parsers are installed with install(), and highlighting/indent are switched on per buffer.
-- Needs the `tree-sitter` CLI >= 0.26.1 (cargo install tree-sitter-cli), tar, curl and a C compiler.

local ensure_installed = {
  "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
  "javascript", "typescript", "html", "scss", "css", "rust", "regex",
}

local function attach(buf, lang)
  if not pcall(vim.treesitter.start, buf, lang) then
    return
  end
  vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

local M = {
  "nvim-treesitter/nvim-treesitter",
  lazy = false, -- the main branch does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    ts.install(ensure_installed)

    local available = {}
    for _, lang in ipairs(ts.get_available()) do
      available[lang] = true
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang then
          return
        end

        if vim.treesitter.language.add(lang) then
          attach(ev.buf, lang)
        elseif available[lang] then
          -- what auto_install = true did on the old branch: fetch the parser on first use
          ts.install(lang):await(function()
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(ev.buf) then
                attach(ev.buf, lang)
              end
            end)
          end)
        end
      end,
    })
  end,
}

return { M }
