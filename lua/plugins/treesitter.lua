return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile" },
	lazy = false,
	dependencies = {
		-- Optional: adds end structure for blade
		"RRethy/nvim-treesitter-endwise",
	},
	config = function()
		-- Set up filetype detection for Blade files
		vim.filetype.add({
			extension = {
				blade = "blade",
			},
			pattern = {
				[".*%.blade%.php"] = "blade",
			},
		})

		require("nvim-treesitter.configs").setup({
			-- language parsers that MUST be installed
			ensure_installed = {
				"bash",
				"c",
				"cpp",
				"css",
				"dockerfile",
				"go",
				"html",
				"javascript",
				"json",
				"lua",
				"markdown",
				"markdown_inline",
				"php",
				"python",
				"rust",
				"svelte",
				"typescript",
				"vue",
				"yaml",
				"blade",
				"php_only",
			},
			auto_install = true,
			sync_install = false,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
			indent = { 
				enable = true,
				-- Disable indent for problematic languages if needed
				disable = {},
			},
			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<CR>",
					node_incremental = "<CR>",
					scope_incremental = "<TAB>",
					node_decremental = "<S-TAB>",
				},
			},
			-- Enable additional modules
			endwise = {
				enable = true,
			},
		})

		-- Additional Blade-specific configurations
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "blade",
			callback = function()
				-- Set up proper commenting for Blade files
				vim.bo.commentstring = "{{-- %s --}}"
				-- Enable HTML-like tag matching
				vim.bo.matchpairs = "(:),{:},[:],<:>"
			end,
		})
	end,
}
