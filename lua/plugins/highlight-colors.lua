-- shows #rrggbb, rgb(), hsl() and CSS named colors with their actual colour as background
return {
  'brenoprata10/nvim-highlight-colors',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {
    render = 'background',
    enable_named_colors = true,
  },
}
