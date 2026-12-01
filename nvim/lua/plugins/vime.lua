return {
	"skanehira/vime.nvim",
	event = "InsertEnter",
	config = function()
		require("vime").setup({
			keymaps = {
				cancel = "<C-c>",
				next_segment = "<Tab>",
				prev_segment = "<S-Tab>",
				expand = "<C-l>",
				shrink = "<C-h>",
				katakana = "<C-q>",
				alphabet = "<C-a>",
			},
			mode_notify = {
				enabled = true,
				duration = 1000, -- ms
				labels = {
					direct = "Mode: D",
					hiragana = "Mode: あ",
					ascii = "Mode: A",
				},
			},
			cmdline = { enabled = true },
			terminal = { enabled = true },
		})
		vim.api.nvim_create_autocmd("InsertLeave", {
			pattern = "*",
			callback = function()
				local vime = require("vime")
				if vime.is_enabled() then
					-- vim.notify("vime toggle off")
					vime.toggle()
				end
			end,
		})
	end,
}
