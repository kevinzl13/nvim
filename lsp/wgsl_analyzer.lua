return {
	cmd = { "wgsl-analyzer" },
	filetypes = { "wgsl" },
	root_markers = { ".git" },
	settings = {
		["wgsl-analyzer"] = {
			inlayHints = {
				enabled = true, -- Mostrar hints en general
				parameterHints = true, -- Nombres de parámetros en llamadas
				renderColons = true, -- Mostrar ":" en hints de tipo/parámetro
				structLayoutHints = false, -- Hints de layout de structs (desactivado por defecto)
				typeHints = true, -- Tipos inferidos en variables
				typeVerbosity = "compact", -- "full", "compact" o "inner"
			},
			-- Otras opciones mencionadas en discusiones recientes:
			-- diagnostics = {
			--   nagaValidation = true,     -- Validación con Naga (por defecto suele estar activa)
			--   nagaValidationErrors = true,
			--   nagaVersion = "main",      -- Versión de Naga a usar
			-- },
		},
	},
}
