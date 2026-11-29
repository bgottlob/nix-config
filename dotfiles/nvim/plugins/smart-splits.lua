local smart_splits = require('smart-splits')

smart_splits.setup({
  ignored_filetypes = { 'NvimTree', 'neo-tree' },
  move = {
    at_edge = 'stop',
  },
  mux = {
    backend = 'smart-splits-backend-kitty',
  },
})

vim.keymap.set('n', '<A-h>', smart_splits.resize_left, { desc = 'Resize split left' })
vim.keymap.set('n', '<A-j>', smart_splits.resize_down, { desc = 'Resize split down' })
vim.keymap.set('n', '<A-k>', smart_splits.resize_up, { desc = 'Resize split up' })
vim.keymap.set('n', '<A-l>', smart_splits.resize_right, { desc = 'Resize split right' })

vim.keymap.set('n', '<C-h>', smart_splits.move_cursor_left, { desc = 'Move to left split' })
vim.keymap.set('n', '<C-j>', smart_splits.move_cursor_down, { desc = 'Move to lower split' })
vim.keymap.set('n', '<C-k>', smart_splits.move_cursor_up, { desc = 'Move to upper split' })
vim.keymap.set('n', '<C-l>', smart_splits.move_cursor_right, { desc = 'Move to right split' })

-- Leave Terminal-Insert mode and move in one step. Snacks automatically returns
-- to Terminal-Insert mode when entering its terminal again.
local function move_from_terminal(move)
  return function()
    vim.cmd('stopinsert')
    move()
  end
end

vim.keymap.set('t', '<C-A-h>', move_from_terminal(smart_splits.move_cursor_left), { desc = 'Move to left split' })
vim.keymap.set('t', '<C-A-j>', move_from_terminal(smart_splits.move_cursor_down), { desc = 'Move to lower split' })
vim.keymap.set('t', '<C-A-k>', move_from_terminal(smart_splits.move_cursor_up), { desc = 'Move to upper split' })
vim.keymap.set('t', '<C-A-l>', move_from_terminal(smart_splits.move_cursor_right), { desc = 'Move to right split' })
