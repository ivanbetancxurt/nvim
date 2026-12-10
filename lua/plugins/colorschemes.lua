return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
	},
	{
		"folke/tokyonight.nvim",
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
	},
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
	},
	{
		"nyoom-engineering/oxocarbon.nvim",
        opts = {
            transparent_mode = true,
        },
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("oxocarbon")
            vim.api.nvim_set_hl(0, "Visual", { bg = "#3edbd8", fg = "#000000"})
		end,
	},
    {
        "nocksock/nazgul-vim",
        --[[
        priority = 1000,
        config = function()
           vim.cmd.colorscheme("nazgul")
           vim.api.nvim_set_hl(0, "Visual", { bg = "#3edbd8", fg = "#000000"})
        end
        --]]
    }
}
