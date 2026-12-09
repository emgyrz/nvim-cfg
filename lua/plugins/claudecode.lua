-- Claude Code inside nvim: the `claude` CLI runs in a snacks terminal and sees the current file
-- and selection; its edits open as diffs to accept/reject. :ClaudeCodeStatus to check the link.
return {
  'coder/claudecode.nvim',
  dependencies = { 'folke/snacks.nvim' },
  opts = {
    terminal = {
      split_side = 'right',
      split_width_percentage = 0.50,
    },
  },
  keys = {
    { '<leader>cc', '<cmd>ClaudeCode<cr>', desc = 'Claude: toggle' },
    { '<leader>cf', '<cmd>ClaudeCodeFocus<cr>', desc = 'Claude: focus' },
    { '<leader>cr', '<cmd>ClaudeCode --resume<cr>', desc = 'Claude: resume session' },
    { '<leader>cC', '<cmd>ClaudeCode --continue<cr>', desc = 'Claude: continue last session' },
    { '<leader>cm', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Claude: select model' },
    { '<leader>cb', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Claude: add current buffer' },
    { '<leader>cs', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Claude: send selection' },
    { '<leader>cs', '<cmd>ClaudeCodeTreeAdd<cr>', desc = 'Claude: add file from tree', ft = { 'NvimTree', 'neo-tree', 'oil', 'minifiles' } },
    { '<leader>ca', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Claude: accept diff' },
    { '<leader>cd', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Claude: deny diff' },
  },
}
