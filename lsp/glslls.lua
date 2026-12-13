return {
	cmd = { "glslls", "--stdin" },

	filetypes = {
		"glsl",
		"vert",
		"tesc",
		"tese",
		"frag",
		"geom",
		"comp",
	},

	root_markers = { ".git" },

	capabilities = {
		offsetEncoding = { "utf-8", "utf-16" },
		textDocument = {
			completion = {
				editsNearCursor = true,
			},
		},
	},
}
