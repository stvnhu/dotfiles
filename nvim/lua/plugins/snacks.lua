return {
	"folke/snacks.nvim",
	priority = 1000,
	init = function()
		vim.keymap.set("n", "<leader>f", function()
			Snacks.picker.explorer({ auto_close = true })
		end, { desc = "Open snacks explorer" })
		vim.keymap.set("n", "<leader>/", function()
			Snacks.picker.grep()
		end, { desc = "Open snacks grep picker" })
		vim.keymap.set("n", "<leader>b", function()
			Snacks.picker.buffers()
		end, { desc = "Open snacks buffer picker" })
		vim.keymap.set("n", "<leader>d", function()
			Snacks.picker.git_diff()
		end, { desc = "Open snacks git diff picker" })
		vim.keymap.set({ "n", "t" }, "<C-\\>", function()
			Snacks.terminal()
		end, { desc = "Toggle snacks terminal" })
	end,
	opts = {
		indent = {
			animate = {
				enabled = false,
			},
		},
		picker = {
			hidden = true,
			ignored = true,
		},
		scroll = {},
		terminal = {
			win = {
				position = "right",
			},
		},
	},
}
