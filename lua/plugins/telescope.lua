local silent_noremap = {noremap = true, silent = true}
return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        {'nvim-lua/plenary.nvim'}
    },
    keys = {
        {
            '<Leader>pg',
            [[<cmd>lua require'telescope.builtin'.git_files{}<CR>]],
            silent_noremap,
            desc = 'Git Files'
        }, {
            '<Leader>pf',
            [[<cmd>lua require'telescope.builtin'.find_files{}<CR>]],
            silent_noremap,
            desc = 'Find Files'
        }, {
            '<Leader>pr',
            [[<cmd>lua require'telescope.builtin'.live_grep{}<CR>]],
            silent_noremap,
            desc = 'Live Grep'
        }, {
            '<Leader>pb', [[<cmd>lua require'telescope.builtin'.buffers{}<CR>]],
            silent_noremap,
            desc = 'Buffers'
        }
    },
    config = function()
        -- ignore subprojects folder
        -- TODO change this so only live_grep? picker is affected
        -- The setup can be completely removed if no sottings are changed
        require('telescope').setup {
            defaults = {file_ignore_patterns = {"subprojects"}}
        }
    end
}
