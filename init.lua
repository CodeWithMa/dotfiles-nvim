require('plugin')
require('keymappings')
require('settings')
require('colorscheme') -- must be loaded after settings or colors won't work because termguicolors are not set yet
require('configs.nvim-colorizer')
