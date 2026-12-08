local utils = require('utils')
local kopts = utils.keymap_opts_gen("Tree")

local function update_keymap()
  local api = require "nvim-tree.api"

  local function find_file()
    api.tree.find_file({
      focus = true,
      open = true,
    })

    vim.cmd.normal('w')
    -- vim.cmd.normal('zs')
  end

  vim.keymap.set('n', '<leader>fs', api.tree.toggle, kopts('tree Structure'))
  vim.keymap.set('n', '<leader>fq', find_file, kopts('tree - Query & show file'))
  vim.keymap.set('n', '<leader>ft', api.tree.focus, kopts('tree - focus Tree'))
end


-- side panels that must not keep nvim open on their own
local sidebar_ft = { NvimTree = true, aerial = true, trouble = true }

-- :q (or <leader>bb) on the last editor window: close the side panels too, so nvim quits
-- instead of leaving a lone tree window (approach from the nvim-tree wiki, "Auto Close")
local function close_sidebars_on_last_quit()
  vim.api.nvim_create_autocmd("QuitPre", {
    group = vim.api.nvim_create_augroup("user_close_sidebars", { clear = true }),
    callback = function()
      local sidebars, normal = {}, 0
      for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if vim.api.nvim_win_get_config(w).relative == "" then
          if sidebar_ft[vim.bo[vim.api.nvim_win_get_buf(w)].filetype] then
            table.insert(sidebars, w)
          else
            normal = normal + 1
          end
        end
      end
      -- the window being quit is the only normal one left
      if normal == 1 then
        for _, w in ipairs(sidebars) do
          pcall(vim.api.nvim_win_close, w, true)
        end
      end
    end,
  })
end


return {
  "nvim-tree/nvim-tree.lua",
  version = "*",

  -- because of auto-session
  -- lazy = true,

  lazy = false,

  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup {
      filters = {
        custom = {"^.git$"}
      },

      git = {
        timeout = 777
      },

      view = {
        centralize_selection = true,
        -- adaptive_size = true
      },

      renderer = {
        full_name = true,
        indent_markers = {
          enable = true,
        }
      },

    }
    update_keymap()
    close_sidebars_on_last_quit()

  end,
}
