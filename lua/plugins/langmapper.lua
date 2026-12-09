-- Commands work in the Russian layout too: `о` = `j`, `дд` = `dd`, `<leader>аа` = `<leader>ff`.
--  * letters: the built-in 'langmap', built below from the plugin's own layout tables;
--  * mappings (own and plugins', <leader>…, <C-…>): langmapper wraps vim.keymap.set & co, so it
--    must load before the other plugins; mappings made before it (global_keys.lua, lazy.nvim key
--    stubs) are translated by automapping() at the end of init.lua;
--  * keys that exist in both layouts on different keys (. , ; : " ? /) are resolved per press by
--    asking the current layout from `xkb-switch -p` (in ЙЦУКЕН the `/` key types `.`).

--- 'langmap' from two layout strings of the same length (same key = same position).
--- Characters that also exist in the English layout are skipped: 'langmap' applies in any
--- layout, so mapping `.` to `/` would break `.` in English (langmapper handles those).
local function build_langmap(en, ru)
  local pairs_list = {}
  for i = 0, vim.fn.strchars(ru) - 1 do
    local r, e = vim.fn.strcharpart(ru, i, 1), vim.fn.strcharpart(en, i, 1)
    if not en:find(r, 1, true) then
      table.insert(pairs_list, vim.fn.escape(r .. e, [[;,"|\]]))
    end
  end
  return table.concat(pairs_list, ',')
end

return {
  -- fork of Wansmer/langmapper.nvim: Cyrillic Ё instead of Latin Ë on the ~ key
  'emgyrz/langmapper.nvim',
  lazy = false,
  priority = 10000, -- before every other plugin, so their mappings get translated too
  config = function()
    -- the plugin's ЙЦУКЕН table, it matches the Linux `ru` layout
    local defaults = require('langmapper.config').config

    -- must be set before setup(): langmapper reads it to decide what it still has to map
    vim.opt.langmap = build_langmap(defaults.default_layout, defaults.layouts.ru.layout)

    require('langmapper').setup({
      layouts = {
        ru = {
          id = 'ru', -- what `xkb-switch -p` prints for the Russian layout
        },
      },
      os = {
        Linux = {
          get_current_layout_id = function()
            if vim.fn.executable('xkb-switch') == 1 then
              return vim.trim(vim.fn.system({ 'xkb-switch', '-p' }))
            end
          end,
        },
      },
    })

    -- nvim_get_keymap / nvim_buf_get_keymap return only the original (latin) mappings,
    -- so which-key and the snacks keymaps picker don't list every mapping twice
    require('langmapper').hack_get_keymap()
  end,
}
