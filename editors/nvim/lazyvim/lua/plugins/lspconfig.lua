return {
	{
		"neovim/nvim-lspconfig",
		opts = function(_, opts)
			opts.servers = vim.tbl_deep_extend("force", opts.servers or {}, {
				taplo = {
					enabled = false,
				},

				tombi = {},

				harper_ls = {
					filetypes = { "markdown", "text", "tex", "typst" },
					settings = {
						["harper-ls"] = {
							dialect = "American",
							diagnosticSeverity = "hint",
							linters = {
								SpellCheck = true,
								SpelledNumbers = false,
								SentenceCapitalization = true,
								LongSentences = true,
								RepeatedWords = true,
								Spaces = true,
								ExpandAbbreviations = false,
							},
						},
					},
				},

				vale_ls = {
					root_markers = { ".vale.ini", ".git" },
					init_options = {
						installVale = false,
						syncOnStartup = false,
					},
				},

				oxlint = {
					keys = {
						{
							"<leader>xf",
							"<cmd>!oxlint --fix %<cr>",
							desc = "Fix All (oxlint)",
						},
					},
				},

				tsc = {
					enabled = true,
					settings = {
						["js/ts"] = {
							inlayHints = {
								parameterNames = { enabled = "all" },
								parameterTypes = { enabled = true },
								variableTypes = { enabled = true },
								propertyDeclarationTypes = { enabled = true },
								functionLikeReturnTypes = { enabled = true },
								enumMemberValues = { enabled = true },
							},
						},
					},
				},

				vtsls = {
					enabled = false,
				},
			})

			return opts
		end,
	},
}
