return {
	"mikavilpas/yazi.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "<leader>-", "<cmd>Yazi cwd<cr>", desc = "Open Yazi in working dir" },
		{ "<C-Up>", "<cmd>Yazi toggle<cr>", desc = "Toggle last Yazi session" },
	},
	opts = {
		open_for_directories = false,
	},
}
