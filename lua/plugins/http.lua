return {
	{
		"BlackLight/nvim-http",
		lazy = false,
		keys = {
			{
				"<leader>hr",
				"<cmd>Http<CR>",
				desc = "Ejecutar petición HTTP",
			},
			{
				"<leader>hs",
				"<cmd>HttpStop<CR>",
				desc = "Detener petición HTTP",
			},
		},
	},
}
