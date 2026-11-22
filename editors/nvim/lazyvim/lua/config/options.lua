-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.textwidth = 100
vim.opt.wrap = false
vim.opt.colorcolumn = "110"

vim.opt.autoread = true
vim.opt.confirm = true

local startup_cwd = vim.uv.cwd()
vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		local git_dir = vim.fs.find(".git", { path = startup_cwd, upward = true })[1]
		if git_dir then
			vim.api.nvim_set_current_dir(vim.fs.dirname(git_dir))
		end
	end,
})

vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_eslint_auto_format = true

vim.g.lazyvim_explorer = false
vim.g.lazyvim_picker = "snacks"

vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Neovim 0.12 rejects fzf-lua's relative RPC socket path on macOS.
vim.g.fzf_lua_server = vim.fn.serverstart(vim.fn.stdpath("run") .. "/fzf-lua." .. os.time())
