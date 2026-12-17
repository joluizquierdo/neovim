vim.pack.add({
	-- dependencies
	"https://github.com/folke/snacks.nvim", -- format the code
	-- plugin
	"https://github.com/nickjvandyke/opencode.nvim",
})

---@type opencode.Opts
vim.g.opencode_opts = {
	server = {
		-- Run `opencode` yourself (e.g. in a herdr pane); never auto-start it.
		start = false,
	},
}

-- OpenCode keymaps - consistent <leader>o prefix
vim.keymap.set({ "n", "x" }, "<leader>oa", function()
	require("opencode").ask("@this: ", { submit = true })
end, { desc = "Ask opencode…" })
vim.keymap.set({ "n", "x" }, "<leader>om", function()
	require("opencode").select()
end, { desc = "Execute opencode action…" })

vim.keymap.set({ "n", "x" }, "<leader>or", function()
	return require("opencode").operator("@this ")
end, { desc = "Add range to opencode", expr = true })
vim.keymap.set("n", "<leader>ol", function()
	return require("opencode").operator("@this ") .. "_"
end, { desc = "Add line to opencode", expr = true })
