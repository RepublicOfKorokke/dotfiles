local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local is_minimal = vim.env.NVIM_MINIMAL == "1"

local minimal_plugins = {
	["github-nvim-theme"] = true,
	["leap.nvim"] = true,
}

local opts = {
	defaults = {
		lazy = true,
		cond = function(plugin)
			if not is_minimal then
				return true
			end
			return minimal_plugins[plugin.name] == true or (plugin._ ~= nil and plugin._.dep == true)
		end,
	},
}

require("lazy").setup("plugins", opts)
