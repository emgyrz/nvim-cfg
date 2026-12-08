-- gsa{motion}{char} add, gsd{char} delete, gsr{old}{new} replace
-- e.g. gsaiw" — wrap word in quotes, gsr"' — change " to '
-- (`s` itself belongs to flash.nvim)
return {
  'nvim-mini/mini.surround',
  opts = {
    mappings = {
      add = 'gsa',
      delete = 'gsd',
      find = 'gsf',
      find_left = 'gsF',
      highlight = 'gsh',
      replace = 'gsr',
      update_n_lines = 'gsn',
    },
  },
}
