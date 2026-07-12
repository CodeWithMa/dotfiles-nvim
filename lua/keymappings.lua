local map = vim.api.nvim_set_keymap
local options = { noremap = true, silent = true }

-- Disable highlight with leader + space
map('n', '<leader><space>', ':noh<CR>', options)

-- Navigation

-- This will disable the arrow keys while you're in normal mode.
-- It also disables the arrow keys in insert mode to force you to get back into
-- normal mode the instant you're done inserting text, which is the "right way"
-- to do things.

map('n', '<up>', '<NOP>', options)
map('n', '<down>', '<NOP>', options)
map('n', '<left>', '<NOP>', options)
map('n', '<right>', '<NOP>', options)
map('i', '<up>', '<NOP>', options)
map('i', '<down>', '<NOP>', options)
map('i', '<left>', '<NOP>', options)
map('i', '<right>', '<NOP>', options)

-- These two lines will make j and k go up and down one 'screen' line. If a
-- line is too long to be in one row then with normal j and k it will jump to
-- the next line and not the rest of the current line.

map('n', 'j', 'gj', options)
map('n', 'k', 'gk', options)

-- Window navigation

map('n', '<A-k>', ':wincmd k<CR>', options)
map('n', '<A-j>', ':wincmd j<CR>', options)
map('n', '<A-h>', ':wincmd h<CR>', options)
map('n', '<A-l>', ':wincmd l<CR>', options)

-- Buffer navigation

map('n', '<C-l>', ':bn<CR>', options)
map('n', '<C-h>', ':bp<CR>', options)

-- Ctrl + c to delete buffer and switch to next
map('n', '<C-c>', ':bdelete<CR>', options)

-- leap fast navigation
vim.keymap.set({ 'n', 'x', 'o' }, 's', '<Plug>(leap)')

-- Comment all the things
-- See https://github.com/neovim/neovim/discussions/29075#discussioncomment-10301473
local operator_rhs = function()
    return require('vim._comment').operator()
end
vim.keymap.set({ 'n', 'x' }, "<leader>c<space>", operator_rhs, { expr = true, desc = 'Toggle comment' })

local line_rhs = function()
    return require('vim._comment').operator() .. '_'
end
vim.keymap.set('n', "<leader>c<space>", line_rhs, { expr = true, desc = 'Toggle comment line' })

local textobject_rhs = function()
    require('vim._comment').textobject()
end
vim.keymap.set({ 'o' }, "<leader>c<space>", textobject_rhs, { desc = 'Comment textobject' })
