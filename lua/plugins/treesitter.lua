return {
    {
        'nvim-treesitter/nvim-treesitter',
        build = ':TSUpdate',
        branch = "main",
        config = function()
            require("nvim-treesitter").setup()
            require("nvim-treesitter").install(
                { "lua", "python", "javascript", "bash", "html", "css", "xml", "tsx", "scss", "sql", "json", "yaml", "java", "c", "go", "gomod", "gosum", "gowork", "make"}
            )

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(ev)
                    pcall(vim.treesitter.start, ev.buf)
                end,
            })
        end
    }
}
