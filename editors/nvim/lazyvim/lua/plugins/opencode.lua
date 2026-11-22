return {
	{
		-- https://github.com/nickjvandyke/opencode.nvim
		"nickjvandyke/opencode.nvim",
		config = function()
			local host = vim.env.OPENCODE_SERVER_HOSTNAME or "127.0.0.1"
			local port = tonumber(vim.env.OPENCODE_SERVER_PORT) or 4096
			local url = string.format("http://%s:%d", host, port)
			local password = vim.env.OPENCODE_SERVER_PASSWORD

			if not password or password == "" then
				local output = vim.fn.system({ "fnox", "get", "OPENCODE_SERVER_PASSWORD" })
				local exit_code = vim.v.shell_error
				local fetched_password = vim.trim(output)

				if exit_code == 0 and fetched_password ~= "" then
					password = fetched_password
				else
					vim.notify(
						"Unable to load OpenCode server password with fnox (exit " .. exit_code .. ")",
						vim.log.levels.WARN
					)
				end
			end

			---@type opencode.Opts
			vim.g.opencode_opts = {
				server = {
					url = url,
					password = password,
				},
			}

			-- Keep OpenCode prompts and commands on the session chosen below.
			local Server = require("opencode.server")
			if not Server._nvim_session_picker_installed then
				local resolve_session = Server.resolve_session
				Server.resolve_session = function(server)
					local selected_id = vim.g.opencode_selected_session_id
					if not selected_id or selected_id == "" then
						return resolve_session(server)
					end

					return server:get_sessions():next(function(sessions)
						for _, session in ipairs(sessions) do
							if session.id == selected_id then
								return session
							end
						end

						return require("opencode.promise").reject(
							"Selected OpenCode session is not available for " .. vim.fn.getcwd()
						)
					end)
				end
				Server._nvim_session_picker_installed = true
			end

			local function with_opencode_session(callback)
				require("opencode.server.discovery")
					.get()
					:next(function(server)
						return server:get_sessions():next(function(sessions)
							if #sessions == 0 then
								vim.notify(
									"No OpenCode sessions found for " .. vim.fn.getcwd(),
									vim.log.levels.WARN,
									{ title = "opencode" }
								)
								return
							end

							vim.ui.select(sessions, {
								prompt = "OpenCode session:",
								format_item = function(session)
									local title = session.title or "Untitled session"
									local selected = session.id == vim.g.opencode_selected_session_id and " [selected]"
										or ""
									return title .. " — " .. session.id .. selected
								end,
							}, function(session)
								if not session then
									return
								end

								vim.g.opencode_selected_session_id = session.id
								vim.g.opencode_session_title = session.title or "Untitled session"
								vim.notify("OpenCode session: " .. (session.title or session.id), vim.log.levels.INFO, {
									title = "opencode",
								})
								callback()
							end)
						end)
					end)
					:catch(function(err)
						vim.notify(tostring(err), vim.log.levels.ERROR, { title = "opencode" })
					end)
			end

			local function refresh_opencode_session_title()
				local function update_title(server)
					server
						:resolve_session()
						:next(function(session)
							vim.g.opencode_session_title = session.title or "Untitled session"
							pcall(function()
								require("lualine").refresh()
							end)
						end)
						:catch(function() end)
				end

				if Server.connected then
					update_title(Server.connected)
				else
					require("opencode.server.discovery").get():next(update_title):catch(function() end)
				end
			end

			vim.api.nvim_create_autocmd("User", {
				pattern = {
					"OpencodeEvent:server.connected",
					"OpencodeEvent:session.created",
					"OpencodeEvent:session.execution.started",
					"OpencodeEvent:session.renamed",
				},
				callback = refresh_opencode_session_title,
			})

			vim.schedule(refresh_opencode_session_title)

			local function choose_opencode_agent()
				require("opencode.server.discovery")
					.get()
					:next(function(server)
						return server:resolve_session():next(function(session)
							return server:request("/api/agent", "GET"):next(function(response)
								local agents = vim.tbl_filter(function(agent)
									return not agent.hidden and (agent.mode == "primary" or agent.mode == "all")
								end, response and response.data or {})
								if #agents == 0 then
									vim.notify("No primary OpenCode agents are available", vim.log.levels.WARN, {
										title = "opencode",
									})
									return
								end

								vim.ui.select(agents, {
									prompt = "OpenCode agent for " .. (session.title or session.id) .. ":",
									format_item = function(agent)
										local selected = agent.id == session.agent and " [selected]" or ""
										return agent.name .. " (" .. agent.id .. ")" .. selected
									end,
								}, function(agent)
									if not agent then
										return
									end

									server
										:request(
											"/api/session/" .. vim.uri_encode(session.id) .. "/agent",
											"POST",
											{ agent = agent.id }
										)
										:next(function()
											vim.notify(
												"OpenCode agent: "
													.. agent.name
													.. " ("
													.. (session.title or session.id)
													.. ")",
												vim.log.levels.INFO,
												{ title = "opencode" }
											)
										end)
										:catch(function(err)
											vim.notify(tostring(err), vim.log.levels.ERROR, { title = "opencode" })
										end)
								end)
							end)
						end)
					end)
					:catch(function(err)
						vim.notify(tostring(err), vim.log.levels.ERROR, { title = "opencode" })
					end)
			end

			vim.o.autoread = true

			-- Recommended/example keymaps
			vim.keymap.set({ "n", "x" }, "<C-a>", function()
				require("opencode").ask("@this: ")
			end, { desc = "Ask OpenCode…" })

			vim.keymap.set({ "n", "x" }, "<C-x>", function()
				require("opencode").select()
			end, { desc = "Select OpenCode…" })

			vim.keymap.set({ "n", "x" }, "go", function()
				return require("opencode").operator("@this")
			end, { desc = "Send range to OpenCode", expr = true })

			vim.keymap.set({ "n" }, "goo", function()
				return require("opencode").operator("@this") .. "_"
			end, { desc = "Send line to OpenCode", expr = true })

			vim.keymap.set({ "n", "x" }, "<leader>as", function()
				with_opencode_session(function() end)
			end, { desc = "Choose OpenCode session" })

			vim.keymap.set({ "n", "x" }, "<leader>aa", choose_opencode_agent, { desc = "Choose OpenCode agent" })

			vim.keymap.set({ "n", "x" }, "<S-C-a>", function()
				with_opencode_session(function()
					require("opencode").ask("@this: ")
				end)
			end, { desc = "Ask OpenCode in selected session" })

			vim.keymap.set({ "n", "x" }, "<S-C-x>", function()
				with_opencode_session(function()
					require("opencode").select()
				end)
			end, { desc = "Select OpenCode action in chosen session" })
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			table.insert(opts.sections.lualine_x, {
				function()
					local statusline = require("opencode").statusline()
					local session_title = vim.g.opencode_session_title
					return session_title and (statusline .. " " .. session_title) or statusline
				end,
			})
		end,
	},
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			opts.sources.per_filetype = opts.sources.per_filetype or {}
			opts.sources.per_filetype.opencode_ask = { "lsp", "buffer" }

			opts.sources.providers = opts.sources.providers or {}
			opts.sources.providers.lsp = opts.sources.providers.lsp or {}
			opts.sources.providers.lsp.fallbacks = {}
			opts.sources.providers.lsp.override = opts.sources.providers.lsp.override or {}

			local get_trigger_characters = opts.sources.providers.lsp.override.get_trigger_characters
			opts.sources.providers.lsp.override.get_trigger_characters = function(self)
				local characters = get_trigger_characters and get_trigger_characters(self)
					or self:get_trigger_characters()
				if not vim.tbl_contains(characters, "@") then
					table.insert(characters, "@")
				end
				return characters
			end

			opts.completion = opts.completion or {}
			opts.completion.trigger = opts.completion.trigger or {}
			opts.completion.trigger.show_on_trigger_character = true
		end,
	},
}
