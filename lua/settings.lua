local o = vim.o -- vim.api.nvim_set_option() — global options
local wo = vim.wo -- vim.api.nvim_buf_set_option() — buffer-local options
local bo = vim.bo -- vim.api.nvim_win_set_option() — window-local options

-- global options
o.hidden=true
o.ignorecase=true -- Seach will be case-insensitive if I search with all lowercase letters
o.smartcase=true -- If I seach with a mix of lower and upper case letters it will be case-sensitive
o.termguicolors=true -- Enables 24-bit RGB color in the TUI.

-- buffer-local options
bo.expandtab=true
bo.smartindent=true

-- window-local options
wo.number=true
wo.relativenumber=true -- Show relative to current line line numbers
wo.signcolumn='yes' -- Always show signcolumn, even if there is are no signs to show

-- Disable mouse
o.mouse=""
