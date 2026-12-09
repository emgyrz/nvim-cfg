-- Applies the last used colorscheme on startup and remembers every change.
--   <leader>ut  pick a theme (live preview)
--   <leader>ub  toggle light/dark (for themes that have both, e.g. gruvbox, kanagawa)
-- The choice is stored in ~/.local/state/nvim/colorscheme.json.

local file = vim.fn.stdpath('state') .. '/colorscheme.json'
local default = { name = 'gruvbox', background = 'light' }

local function read()
  local ok, data = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(file), '\n'))
  end)
  if ok and type(data) == 'table' and type(data.name) == 'string' then
    return data
  end
  return default
end

-- At startup nvim asks the terminal for its background colour and sets 'background' from the
-- answer, which can arrive after the theme is applied (a dark terminal then breaks a light
-- theme). nvim turns this off only when 'background' was set by :set in vimscript, not from Lua
-- as here, so switch it off explicitly: the theme is chosen by hand.
-- (the 'nvim.tty' group exists only with a terminal UI, not in headless mode or GUIs)
local ok_tty, tty_autocmds = pcall(vim.api.nvim_get_autocmds, { group = 'nvim.tty', event = 'TermResponse' })
for _, au in ipairs(ok_tty and tty_autocmds or {}) do
  if au.desc and au.desc:find("'background'", 1, true) then
    vim.api.nvim_del_autocmd(au.id)
  end
end

-- the theme as it was given to :colorscheme, and the 'background' it ended up with
local current = { name = nil, background = nil }

local function apply(theme)
  vim.o.background = theme.background or 'dark'
  local ok = pcall(vim.cmd.colorscheme, theme.name)
  if ok then
    current = { name = theme.name, background = vim.o.background }
  end
  return ok
end

-- Plugins have already set their highlights against nvim's built-in colours by now. Themes clear
-- highlights only when switching from another theme (g:colors_name set), and plugins like
-- bufferline never overwrite existing groups, so start from a clean slate the way a theme switch
-- does; plugins re-derive their colours on the ColorScheme event.
vim.cmd('hi clear')

-- theme plugins are lazy-loaded by lazy.nvim on :colorscheme
if not apply(read()) then
  apply(default)
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('user_remember_theme', { clear = true }),
  callback = function(ev)
    -- ev.match is the name as given to :colorscheme (e.g. kanagawa-dragon),
    -- vim.g.colors_name is only the family name for some themes
    local data = { name = ev.match, background = vim.o.background }
    current = data
    vim.schedule(function()
      vim.fn.writefile({ vim.json.encode(data) }, file)
    end)
  end,
})

vim.keymap.set('n', '<leader>ut', function() Snacks.picker.colorschemes() end, { desc = 'Theme: pick colorscheme' })
-- Setting 'background' makes nvim reload the theme. A theme with only one variant (dayfox,
-- carbonfox, ...) switches 'background' back while loading, and nvim then resets the base
-- highlights, leaving a mix of colours. So check what the theme accepted and undo if needed.
vim.keymap.set('n', '<leader>ub', function()
  local before = current
  local target = vim.o.background == 'dark' and 'light' or 'dark'
  vim.o.background = target -- reloads the theme synchronously, ColorScheme updates `current`
  if current.background ~= target and before.name then
    vim.o.background = before.background
    vim.cmd.colorscheme(before.name)
    vim.notify(('«%s» has no %s variant'):format(before.name, target), vim.log.levels.WARN, { title = 'Theme' })
  end
end, { desc = 'Theme: toggle light/dark' })
