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
                ensure_installed = { "lua_ls", "pyright", "eslint", "vtsls", "cssls", "sqls", "jsonls", "yamlls", "jdtls", "clangd", "gopls" },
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

            -- mason-lspconfig auto-enables every installed server, so basedpyright
            -- runs too. It reads `basedpyright.analysis` (not `python.analysis`)
            -- and defaults to the very strict "recommended" mode.
            vim.lsp.config("basedpyright", {
                capabilities = capabilities,
                settings = {
                    basedpyright = {
                        analysis = {
                            -- "off" | "basic" | "standard" | "strict" | "recommended" | "all"
                            typeCheckingMode = "standard",
                            diagnosticMode = "openFilesOnly",
                            useLibraryCodeForTypes = true,
                        },
                    },
                },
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

            vim.lsp.config('gopls', {
                capabilities = capabilities,
                settings = {
                    gopls = {
                        gofumpt = true,            -- stricter superset of gofmt
                        usePlaceholders = true,    -- fill in func params on completion
                        staticcheck = true,        -- extra lint diagnostics
                        completeUnimported = true, -- complete + auto-import unimported packages
                        analyses = { unusedparams = true, shadow = true },
                    },
                },
            })

            -- Go: organize imports + format on save
            vim.api.nvim_create_autocmd("BufWritePre", {
                pattern = "*.go",
                callback = function(ev)
                    local client = vim.lsp.get_clients({ bufnr = ev.buf, name = "gopls" })[1]
                    if not client then return end

                    local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
                    params.context = { only = { "source.organizeImports" }, diagnostics = {} }
                    local res = client:request_sync("textDocument/codeAction", params, 1000, ev.buf)
                    for _, action in ipairs((res and res.result) or {}) do
                        if action.edit then
                            vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
                        end
                    end

                    vim.lsp.buf.format({ bufnr = ev.buf, name = "gopls", async = false })
                end,
            })

            vim.lsp.config('sqls', {
                capabilities = capabilities,
            })

            vim.lsp.enable({ 'lua_ls', 'pyright', 'vtsls', 'eslint', 'cssls', 'jsonls', 'yamlls', 'jdtls', 'sqls', 'clangd', 'gopls' })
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
