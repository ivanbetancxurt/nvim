return {
    {
        "mason-org/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "pyright", "eslint", "vtsls", "cssls", "sqls", "jsonls", "yamlls", "jdtls", "clangd" },
            })
        end
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            local capabilities = require('cmp_nvim_lsp').default_capabilities()

            vim.lsp.config('lua_ls', {
                capabilities = capabilities,
                settings = {
                    Lua = {
                        diagnostics = { globals = { 'vim' } }
                    }
                }
            })

            vim.lsp.config("pyright", {
                capabilities = capabilities,
                settings = {
                    python = {
                        analysis = {
                            typeCheckingMode = "off",
                            -- Only analyze files you actually have open, instead
                            -- of indexing the entire workspace tree (venvs, etc.)
                            diagnosticMode = "openFilesOnly",
                            useLibraryCodeForTypes = true,
                        },
                    }
                }
            })

            vim.lsp.config('vtsls', {
                capabilities = capabilities,
                settings = {
                    typescript = {
                        -- Cap the tsserver heap (in MB) so it can't balloon to
                        -- multiple gigabytes on large node_modules projects.
                        tsserver = { maxTsServerMemory = 3072 },
                    },
                    javascript = {
                        tsserver = { maxTsServerMemory = 3072 },
                    },
                },
            })


            vim.lsp.config('eslint', {
                capabilities = capabilities,
            })

            vim.lsp.config('cssls', {
                capabilities = capabilities,
            })

            vim.lsp.config('jsonls', {
                capabilities = capabilities,
            })

            vim.lsp.config('yamlls', {
                capabilities = capabilities,
            })

            vim.lsp.config('jdtls', {
                capabilities = capabilities,
            })

            vim.lsp.config('clangd', {
                capabilities = capabilities,
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=iwyu",
                    "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4}",
                },
            })

            vim.lsp.config('sqls', {
                capabilities = capabilities,
            })

            vim.lsp.enable({ 'lua_ls', 'pyright', 'vtsls', 'eslint', 'cssls', 'jsonls', 'yamlls', 'jdtls', 'sqls', 'clangd' })
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ev)
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = ev.buf })
                    vim.keymap.set("n", "<leader>c", vim.diagnostic.open_float, {})
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
                end,
            })
            vim.diagnostic.config({
                virtual_text = true
            })
        end
    }
}
