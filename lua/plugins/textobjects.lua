-- treesitter text objects (main branch: setup() + own keymaps)
--   af/if function, ac/ic class, aa/ia argument   — e.g. daf, cif, vac
--   ]m/[m next/prev function start, ]M/[M function end
local function sel(query)
  return function()
    require('nvim-treesitter-textobjects.select').select_textobject(query, 'textobjects')
  end
end

local function move(fn, query)
  return function()
    require('nvim-treesitter-textobjects.move')[fn](query, 'textobjects')
  end
end

return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  branch = 'main',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },

  config = function()
    require('nvim-treesitter-textobjects').setup({
      select = { lookahead = true },
      move = { set_jumps = true },
    })

    local map = vim.keymap.set
    map({ 'x', 'o' }, 'af', sel('@function.outer'), { desc = 'TS: a function' })
    map({ 'x', 'o' }, 'if', sel('@function.inner'), { desc = 'TS: inner function' })
    map({ 'x', 'o' }, 'ac', sel('@class.outer'), { desc = 'TS: a class' })
    map({ 'x', 'o' }, 'ic', sel('@class.inner'), { desc = 'TS: inner class' })
    map({ 'x', 'o' }, 'aa', sel('@parameter.outer'), { desc = 'TS: an argument' })
    map({ 'x', 'o' }, 'ia', sel('@parameter.inner'), { desc = 'TS: inner argument' })

    map({ 'n', 'x', 'o' }, ']m', move('goto_next_start', '@function.outer'), { desc = 'TS: next function start' })
    map({ 'n', 'x', 'o' }, '[m', move('goto_previous_start', '@function.outer'), { desc = 'TS: prev function start' })
    map({ 'n', 'x', 'o' }, ']M', move('goto_next_end', '@function.outer'), { desc = 'TS: next function end' })
    map({ 'n', 'x', 'o' }, '[M', move('goto_previous_end', '@function.outer'), { desc = 'TS: prev function end' })
  end,
}
