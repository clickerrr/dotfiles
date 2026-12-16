return {
	"navarasu/onedark.nvim",
	name = "onedark",
	lazy = false,
	priority = 1000,
	config = function()
		require("onedark").setup({ style = "darker" })
		require("onedark").load()

		vim.cmd.colorscheme("onedark")
	end,
}
