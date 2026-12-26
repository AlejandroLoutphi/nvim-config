-- Leader key maps
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- bad for startup time when on ???
vim.opt.filetype = 'off'
vim.opt.syntax = 'off'

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
-- vim.opt.expandtab = true

vim.opt.undofile = true

-- Smart case when searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- vim.opt.signcolumn = 'yes'

vim.opt.updatetime = 250
vim.opt.timeoutlen = 250

vim.opt.scrolloff = 10

-- Clear highlights when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '<leader>q', '<cmd>cwindow<CR>', { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '<leader>c', ':new | te! ', { desc = 'Open terminal [C]ommand in new window' })
-- exit terminal easier
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- just magic thing to make highlighting when yanking work
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.opt.filetype = 'on'

vim.pack.add({
		-- { src = 'https://github.com/lewis6991/gitsigns.nvim', version = 'release' },
		{ src = 'https://github.com/tpope/vim-fugitive', version = 'v3.7' },
		-- Harpoon is probably using master which is probably bad
		-- {src = 'https://github.com/ThePrimeagen/Harpoon' },
		{ src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' },
		{ src = 'https://github.com/mslvx/obscure.nvim', version = 'v3.4.1' },
		{ src = 'https://github.com/vague-theme/vague.nvim', version = 'v2.1.3' },
		-- ts-forge is probably using master which is probably bad
		{ src = 'https://github.com/reybits/ts-forge.nvim' },
})

-- NetRW replacement
require('mini.files').setup({
	mappings = {
		go_in_plus = '<CR>',
		go_out_plus = '<ESC>',
	}
})
vim.keymap.set('n', '<leader>f', MiniFiles.open, { desc = 'Open [F]ile tree' })

function open_vim_rc()
	MiniFiles.open(vim.fn.stdpath('config'))
end
vim.api.nvim_create_user_command('Vimrc', open_vim_rc, {})


-- require('gitsigns').setup()
require('mini.diff').setup()

require('mini.pairs').setup()

require('mini.pick').setup()

function open_minipick_files()
end
vim.keymap.set('n', '<leader>sh', MiniPick.builtin.help, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sg', MiniPick.builtin.grep_live, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sr', MiniPick.builtin.resume, { desc = '[S]earch [R]esume' })
vim.keymap.set('n', '<leader>sb', MiniPick.builtin.buffers, { desc = '[ ] Find existing buffers' })
vim.keymap.set('n', '<leader>sf', function() 
	local items = vim.schedule_wrap(function()
		MiniPick.set_picker_items_from_cli({ 'fd', '-I' })
	end)
	MiniPick.start({ source = { items = items, name = 'Files' } })
end, { desc = '[S]earch [F]iles' })

require('mini.icons').setup({
	style = 'ascii'
})

-- as it turns out autocomplete just does the same as what I would
-- want out of a completion plugin. Maybe if I use LSP's this may change?
vim.opt.autocomplete = true
-- require('mini.completion').setup({})

-- Harpoon config; replace with chentoast/marks.nvim ?
-- local harpoon_mark = require 'harpoon.mark'
-- local harpoon_ui = require 'harpoon.mark'
-- vim.keymap.set('n', '<leader>a', harpoon_mark.add_file)
-- vim.keymap.set('n', '<C-e>', harpoon_ui.toggle_quick_menu)
--
-- vim.keymap.set('n', '<C-h>', function()
-- 	harpoon_ui.nav_file(1)
-- end)
-- vim.keymap.set('n', '<C-j>', function()
-- 	harpoon_ui.nav_file(2)
-- end)
-- vim.keymap.set('n', '<C-k>', function()
-- 	harpoon_ui.nav_file(3)
-- end)
-- vim.keymap.set('n', '<C-l>', function()
-- 	harpoon_ui.nav_file(4)
-- end)

-- ts-forge is just to install treesitter parsers
require("ts-forge").setup({
    ensure_installed = {
		-- these are just the vim default included parsers
		-- 'c',
		-- 'lua',
		-- 'markdown',
		-- 'markdown_inline',
		-- 'query',
		-- 'vim',
		-- 'vimdoc',
		-- include more parsers here
		'bash',
		'cpp',
		'css',
		'html',
		'java',
		'javascript',
		'json',
		'python',
		'tsx',
		'typescript',
		'yaml',
	},

    auto_install = false,

    install_dir = vim.fn.stdpath("data") .. "/site",
})

vim.api.nvim_create_autocmd('BufEnter', {
	desc = 'Enable Treesitter for current buffer',
	callback = function()
		-- local buf = vim.api.nvim_get_current_buf()
		-- if pcall(vim.treesitter.get_parser, buf) then
		-- 	vim.treesitter.start(buf, vim.bo[buf].filetype)
		-- end
		pcall(vim.treesitter.start)
	end,
})

-- Colorscheme
-- require('obscure').setup()
require('vague').setup({
	bold = false,
	italic = false,
	colors = {
		bg = "#080808",
	}
})

vim.cmd.colorscheme('vague')

-- Color fix
-- vim.opt.termguicolors = true
vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })

vim.o.pumblend = 0
vim.o.winblend = 0

-- Terminal :! fix
vim.opt.shell = 'C:\\msys64\\usr\\bin\\bash.exe';
vim.opt.shellcmdflag = '-c'
vim.opt.shellxquote = ''
vim.opt.shellpipe = '2>&1 | tee'
vim.opt.shellslash = true
vim.opt.makeprg = './build.bat'
vim.opt.errorformat = '%f:%l:%c: %m,%f:%l: %m'

local err_files_path = vim.fn.stdpath('data') .. '/err_files'

if vim.fn.isdirectory(err_files_path) == 0 then
	vim.fn.mkdir(err_files_path)
end
vim.opt.errorfile = err_files_path .. '/nvim.txt'
vim.opt.makeef =  err_files_path .. '/makeef.txt'

-- Startup time fix
vim.opt.foldenable = false
vim.opt.shadafile = 'NONE'

vim.opt.swapfile = false;
