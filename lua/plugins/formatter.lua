local silent_noremap = {noremap = true, silent = true}
return {
    'mhartington/formatter.nvim',
    keys = {{'<leader>f', ':Format<CR>', silent_noremap}},
    config = function()

        local clangFormatter = {
            function()
                return {
                    exe = "clang-format",
                    args = {"--assume-filename=" .. vim.fn.expand("%:t")},
                    stdin = true
                }
            end
        }

        local prettierFormatter = {
            function()
                return {
                    exe = "prettier",
                    args = {'--stdin-filepath', vim.fn.expand("%:p")},
                    stdin = true
                }
            end
        }

        local shFormatter = {
            function()
                return {exe = "shfmt", args = {'-i', '2'}, stdin = true}
            end
        }

        require('formatter').setup({
            logging = false,
            filetype = {
                c = clangFormatter,
                cpp = clangFormatter,
                html = prettierFormatter,
                javascript = prettierFormatter,
                json = {
                    function()
                        return {
                            exe = "prettier",
                            args = {
                                '--stdin-filepath', vim.fn.expand("%:p"),
                                '--parser', 'json'
                            },
                            stdin = true
                        }
                    end
                },
                -- Install python-ly for the ly binary
                lilypond = {
                    function()
                        return {exe = "ly", args = {'indent'}, stdin = true}
                    end
                },
                lua = {
                    function()
                        return {exe = "lua-format", args = {}, stdin = true}
                    end
                },
                markdown = prettierFormatter,
                python = {
                    function()
                        return {exe = "black", args = {'-q', '-'}, stdin = true}
                    end
                },
                rust = {
                    function()
                        return {
                            exe = "rustfmt",
                            args = {"--edition 2024"},
                            stdin = true
                        }
                    end
                },
                sh = shFormatter,
                tex = {
                    function()
                        return {
                            exe = "latexindent",
                            args = {'-g /dev/null', '2>/dev/null'},
                            stdin = true
                        }
                    end
                },
                typescript = {
                    function()
                        return {
                            exe = "prettier",
                            args = {
                                '--stdin-filepath', vim.fn.expand("%:p"),
                                '--parser', 'typescript'
                            },
                            stdin = true
                        }
                    end
                },
                xml = {
                    function()
                        return {
                            exe = "tidy",
                            args = {
                                '-quiet', '-xml', '--indent auto',
                                '--vertical-space yes', '--tidy-mark no'
                            },
                            stdin = true
                        }
                    end
                },
                yaml = {
                    function()
                        return {
                            exe = "prettier",
                            args = {
                                '--stdin-filepath', vim.fn.expand("%:p"),
                                '--parser', 'yaml'
                            },
                            stdin = true
                        }
                    end
                },
                zsh = shFormatter
            }
        })
    end
}
