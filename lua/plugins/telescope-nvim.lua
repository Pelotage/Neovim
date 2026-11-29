-- Fuzzy finder
return {
    -- https://github.com/nvim-telescope/telescope.nvim
    'nvim-telescope/telescope.nvim',
    lazy = true,
    dependencies = {
        -- https://github.com/nvim-lua/plenary.nvim
        { 'nvim-lua/plenary.nvim' },
        {
            -- https://github.com/nvim-telescope/telescope-fzf-native.nvim
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
            cond = function()
                return vim.fn.executable 'make' == 1
            end,
        },
    },
    opts = {
        defaults = {
            -- Lua patterns matched against the path; .gitignore'd files are already skipped by rg/fd
            file_ignore_patterns = {
                "^%.git/",  -- the .git directory itself (but not .gitignore etc.)
                "/%.git/",
                "%.o$",     -- object files
            },
            layout_config = {
                vertical = {
                    width = 0.75
                }
            },
            path_display = {
                filename_first = {
                    reverse_directories = false
                }
            },
        },
        pickers = {
            -- show dotfiles like .gitignore / .env (needs ripgrep or fd to respect .gitignore)
            find_files = { hidden = true },
        },
    }
}
