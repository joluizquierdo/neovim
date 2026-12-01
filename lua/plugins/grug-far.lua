-- 1. Declare the plugin
vim.pack.add({ "https://github.com/MagicDuck/grug-far.nvim" })

-- 2. Require
local grug_far = require("grug-far")

-- 3. Setup
-- Search hidden files (e.g. .github/) like Telescope does, but keep .git/ excluded
grug_far.setup({
	engines = {
		ripgrep = {
			extraArgs = "--hidden --glob=!.git/",
		},
	},
})

-- 4. Keymaps
vim.keymap.set("n", "<leader>rr", function()
	grug_far.open()
end, { desc = "Find and replace in files (grug-far)" })

vim.keymap.set("n", "<leader>rw", function()
	grug_far.open({ prefills = { search = vim.fn.expand("<cword>") } })
end, { desc = "Replace word under cursor in files (grug-far)" })

vim.keymap.set("x", "<leader>rr", function()
	grug_far.with_visual_selection()
end, { desc = "Find and replace selection in files (grug-far)" })
