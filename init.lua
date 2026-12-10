-- [[ Plugin install/update hooks ]]
-- These must be registered before the first `vim.pack.add()` call. When
-- nvim-pack-lock.json exists, that first call installs *every* plugin in the
-- lockfile at once, so a hook registered later would miss the install.
-- See `:help vim.pack-events`
vim.api.nvim_create_autocmd('PackChanged', {
	group = vim.api.nvim_create_augroup('pack-build-hooks', { clear = true }),
	callback = function(ev)
		local d = ev.data
		if d.kind ~= 'install' and d.kind ~= 'update' then return end
		local name = d.spec.name

		-- Build the native fzf sorter for Telescope
		if name == 'telescope-fzf-native.nvim' then
			local r = vim.system({ 'make' }, { cwd = d.path }):wait()
			if r.code ~= 0 then
				vim.notify('fzf-native build failed:\n' .. (r.stderr or ''), vim.log.levels.ERROR)
			end
			return
		end

		-- Update treesitter parsers to match the plugin version
		if name == 'nvim-treesitter' then
			if not d.active then vim.cmd.packadd 'nvim-treesitter' end
			vim.cmd 'TSUpdate'
			return
		end
	end,
})

require('config.options')
require('config.keymaps')
require('config.plugins.telescope')
require('config.plugins.lsp')
require('config.plugins.treesitter')
require('config.plugins.cyberdream')
require('config.plugins.mini')
require('config.plugins.guess-indent')
