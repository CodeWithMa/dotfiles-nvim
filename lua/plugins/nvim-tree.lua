local silent_noremap = {noremap = true, silent = true}
return {
    'nvim-tree/nvim-tree.lua',
    dependencies = {'nvim-tree/nvim-web-devicons'},
    keys = {
        {
            '<leader>tt',
            ':NvimTreeToggle<CR>',
            silent_noremap,
            desc = 'Toggle Tree'
        }

    },
    config = function() require'nvim-tree'.setup() end
}
