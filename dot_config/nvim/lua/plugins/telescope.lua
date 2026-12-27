return {
	{ -- Fuzzy Finder (files, lsp, etc)
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			{ "nvim-tree/nvim-web-devicons" },
		},
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown(),
					},
				},
			})
			pcall(require("telescope").load_extension, "fzf")
			pcall(require("telescope").load_extension, "ui-select")

			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "[F]ind [F]iles" })
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "[F]ind by [G]rep" })
			vim.keymap.set("n", "<leader>fr", builtin.git_files, { desc = "[F]ind in git [R]epo" })
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "[F]ind in [B]uffers" })
      vim.keymap.set("n", "fm", function() builtin.man_pages({ sections = {"1", "2", "3"} }) end, { desc = "[F]ind in [M]an pages" })
      vim.keymap.set("n", "<leader>fe", builtin.registers, { desc = "[F]ind in R[e]gisters" })
		end,
	},
}
