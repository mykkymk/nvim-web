return function(lspconfig, capabilities, on_attach)
	lspconfig.djangols.setup({
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "django", "html" },
	})
end
