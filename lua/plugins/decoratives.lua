return {
	-- Bufferline
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({
				options = {
					tab_size = 18,
					numbers = "ordinal",
					separator_style = "slant",
					offsets = {
						{
							fileType = "NvimTree",
							text = function()
								return vim.fn.getcwd()
							end,
							highlight = "Directory",
							text_align = "left",
							separator = true,
							padding = 18,
						},
					},
				},
			})

			vim.keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>", { noremap = true })
			vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>w", "<Cmd>bd<CR>", { noremap = true })
		end,
	},

	-- Status line
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				options = {
					theme = "horizon",
				},
			})
		end,
	},

    -- Transparent background
	{
		"tribela/transparent.nvim",
		event = "VimEnter",
		config = function()
			require("transparent").setup({
				extra_groups = { "NormalNC" },
			})

			local function clear_all_backgrounds()
				require("transparent").clear_backgrounds()
			end

			vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter", "ColorScheme" }, {
				pattern = "*",
				callback = clear_all_backgrounds,
			})

			clear_all_backgrounds()
		end,
	},
}
