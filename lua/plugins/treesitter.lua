return {
	-- primero cargo install or b install tree-sitter-cli
	-- tree-sitter --version
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",

	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
		"neovim-treesitter/treesitter-parser-registry",
	},

	config = function()
		local ts = require("nvim-treesitter")

		ts.setup({})

		local parsers = {
			"vim",
			"vimdoc",
			"lua",
			"python",
			"c",
			"cpp",
			"javascript",
			"typescript",
			"jsx",
			"tsx",
			"json",
			"bash",
			"rust",
			"go",
			"markdown",
			"yaml",
			"toml",
			"html",
			"css",
			"cmake",
			"make",
			"nasm",
			"glsl",
			"wgsl",
		}

		-- Instalación explícita de la lista que quieres tener siempre
		ts.install(parsers)

		-- Arrancar Treesitter en los filetypes que controlas
		vim.api.nvim_create_autocmd("FileType", {
			pattern = parsers,
			callback = function()
				vim.treesitter.start()
			end,
		})

		-- Textobjects
		require("nvim-treesitter-textobjects").setup({
			select = { lookahead = true },
		})

		-- Keymaps manuales para textobjects (API nueva)
		local select = require("nvim-treesitter-textobjects.select")

		local function map(lhs, query, group)
			vim.keymap.set({ "x", "o" }, lhs, function()
				select.select_textobject(query, group or "textobjects")
			end, { desc = "TS select " .. query })
		end

		-- Functions
		map("af", "@function.outer")
		map("if", "@function.inner")

		-- Classes
		map("ac", "@class.outer")
		map("ic", "@class.inner")

		-- Conditionals
		map("ca", "@conditional.outer")
		map("ci", "@conditional.inner")

		-- Loops
		map("al", "@loop.outer")
		map("il", "@loop.inner")

		-- Local scope
		map("as", "@local.scope", "locals")

		-- Clave: as usa el grupo "locals"
		map("as", "@local.scope", "locals")
	end,
}
