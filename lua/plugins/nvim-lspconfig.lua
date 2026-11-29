-- LSP Support (Updated for Neovim 0.12 with Python and Java Support)
return {
    -- LSP Configuration
    -- https://github.com/neovim/nvim-lspconfig
    'neovim/nvim-lspconfig',
    event = 'VeryLazy',
    dependencies = {
        -- LSP Management
        -- https://github.com/williamboman/mason.nvim
        { 'williamboman/mason.nvim' },
        -- https://github.com/williamboman/mason-lspconfig.nvim
        { 'williamboman/mason-lspconfig.nvim' },

        -- Useful status updates for LSP
        -- https://github.com/j-hui/fidget.nvim
        { 'j-hui/fidget.nvim',                opts = {} },

        -- Additional lua configuration, makes nvim stuff amazing!
        -- https://github.com/folke/neodev.nvim
        { 'folke/neodev.nvim',                opts = {} },
    },
    config = function()
        -- Define capabilities and attach functions
        local lsp_capabilities = require('cmp_nvim_lsp').default_capabilities()

        local lsp_attach = function(client, bufnr)
            -- Enable inlay hints if available (Neovim 0.10+)
            if client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
                vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end

            -- Disable formatting for pylsp (we'll use black/isort via conform.nvim instead)
            if client.name == 'pylsp' then
                client.server_capabilities.documentFormattingProvider = false
                client.server_capabilities.documentRangeFormattingProvider = false
            end

            -- Java-specific configurations
            if client.name == 'jdtls' then
                -- Enable code lens refresh for Java
                if client.server_capabilities.codeLensProvider then
                    vim.api.nvim_create_autocmd({ 'BufEnter', 'CursorHold', 'InsertLeave' }, {
                        buffer = bufnr,
                        callback = vim.lsp.codelens.refresh,
                    })
                end
            end
        end

        -- Configure diagnostics display (Updated for 0.12)
        vim.diagnostic.config({
            virtual_text = {
                enabled = true,
                source = "if_many",
                prefix = "●", -- Could be '■', '▎', 'x', '●'
            },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "✘",
                    [vim.diagnostic.severity.WARN] = "▲",
                    [vim.diagnostic.severity.HINT] = "⚑",
                    [vim.diagnostic.severity.INFO] = "»",
                },
            },
            underline = true,
            update_in_insert = false,
            severity_sort = true,
            float = {
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
                focusable = false,
            },
        })

        require('mason').setup({
            ensure_installed = {
                -- Python development tools
                'black',   -- Python code formatter
                'isort',   -- Python import sorter
                'flake8',  -- Python linter
                'debugpy', -- Python debugger adapter

                -- Java development tools
                'jdtls',              -- Java Language Server
                'java-debug-adapter', -- Java debugger adapter
                'java-test',          -- Java test runner
                'google-java-format', -- Java code formatter

                -- Lua development tools
                'stylua', -- Lua formatter

                -- C/C++ development tools
                'clang-format', -- C/C++ code formatter
                'codelldb',     -- Debugger

                -- Other formatters
                'prettier', -- JS/TS/JSON/YAML formatter
            },
        })

        -- Shared settings for every server started via vim.lsp.enable (mason-lspconfig auto-enables installed ones).
        -- lsp_attach runs from LspAttach rather than on_attach, because a server's own on_attach would replace ours.
        vim.lsp.config('*', { capabilities = lsp_capabilities })
        vim.api.nvim_create_autocmd('LspAttach', {
            callback = function(args)
                lsp_attach(vim.lsp.get_client_by_id(args.data.client_id), args.buf)
            end,
        })

        -- Lua LSP settings
        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    diagnostics = {
                        -- Get the language server to recognize the `vim` global
                        globals = { 'vim' },
                    },
                    workspace = {
                        -- Make the server aware of Neovim runtime files
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false,
                    },
                    telemetry = {
                        enable = false,
                    },
                },
            },
        })

        -- Python LSP settings (python-lsp-server)
        vim.lsp.config('pylsp', {
            settings = {
                pylsp = {
                    plugins = {
                        -- Enable/disable plugins
                        pycodestyle = { enabled = true, maxLineLength = 88 },
                        pydocstyle = { enabled = false },
                        pyflakes = { enabled = true },
                        pylint = { enabled = false },
                        rope_completion = { enabled = true },
                        yapf = { enabled = false },
                        autopep8 = { enabled = false },
                        -- Note: black and isort will be handled by conform.nvim
                        black = { enabled = false },
                        isort = { enabled = false },
                        flake8 = { enabled = false }, -- We'll use nvim-lint for this
                    }
                }
            },
        })

        -- C/C++ LSP settings (clangd)
        vim.lsp.config('clangd', {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--completion-style=detailed",
                "--header-insertion=iwyu",
                "--suggest-missing-includes",
            },
            init_options = {
                clangdFileStatus = true,
            },
        })

        -- Rust LSP settings (rust-analyzer from rustup, not mason, so it matches your toolchain)
        vim.lsp.config('rust_analyzer', {
            settings = {
                ['rust-analyzer'] = {
                    check = { command = 'clippy' }, -- clippy lints on save
                    cargo = { allFeatures = true },
                },
            },
        })
        vim.lsp.enable('rust_analyzer') -- not installed by mason, so enable it ourselves

        require('mason-lspconfig').setup({
            -- Install these LSPs automatically
            ensure_installed = {
                -- 'bashls', -- requires npm to be installed
                -- 'cssls', -- requires npm to be installed
                -- 'html', -- requires npm to be installed
                'lua_ls',
                'pylsp', -- Python LSP server (python-lsp-server)
                'jdtls', -- Java Language Server
                -- 'jsonls', -- requires npm to be installed
                'lemminx',
                'marksman',
                'quick_lint_js',
                'clangd', -- C/C++ LSP server
                -- 'tsserver', -- requires npm to be installed
                -- 'yamlls', -- requires npm to be installed
            },
            -- mason-lspconfig v2 auto-starts installed servers; jdtls is started by nvim-jdtls below,
            -- so letting it auto-start too would launch a second, conflicting jdtls
            automatic_enable = { exclude = { 'jdtls' } },
        })

        -- Start jdtls when a Java file opens, with the root found from that file (not from startup cwd)
        local function start_jdtls(bufnr)
            local root_dir = vim.fs.root(bufnr, { 'pom.xml', 'build.gradle', 'build.gradle.kts', '.git' })
                or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)) -- lone .java file
            local workspace_dir = vim.fn.stdpath('data') .. '/jdtls_workspaces/' ..
                vim.fn.fnamemodify(root_dir, ':p:h:t')
            require('jdtls').start_or_attach({
                cmd = { 'jdtls', '-data', workspace_dir },
                root_dir = root_dir,
                capabilities = lsp_capabilities, -- lsp_attach runs via the LspAttach autocmd
            })
        end
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "java",
            callback = function(args) start_jdtls(args.buf) end,
        })
        -- lspconfig loads lazily, so a Java file opened at startup already fired FileType
        if vim.bo.filetype == 'java' then start_jdtls(0) end
        -- Globally configure all LSP floating preview popups (like hover, signature help, etc)
        local open_floating_preview = vim.lsp.util.open_floating_preview
        function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
            opts = opts or {}
            opts.border = opts.border or "rounded" -- Set border to rounded
            return open_floating_preview(contents, syntax, opts, ...)
        end
    end
}
