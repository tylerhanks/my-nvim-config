vim.pack.add({
	"https://github.com/scottmckendry/cyberdream.nvim",
})

vim.cmd("colorscheme cyberdream")

require("cyberdream").setup({
	transparent = true,
})
