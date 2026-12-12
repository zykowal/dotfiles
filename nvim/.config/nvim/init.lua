-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================
do
	vim.loader.enable()
	vim.g.mapleader = " "
	vim.g.maplocalleader = " "

	vim.schedule(function()
		vim.o.clipboard = "unnamedplus"
	end)
	vim.o.tabclose = "uselast"
	vim.o.breakindent = true
	vim.o.cmdheight = 1
	vim.o.confirm = true
	vim.o.copyindent = true
	vim.o.cursorline = false
	vim.opt.diffopt:append({ "algorithm:histogram", "linematch:60" })
	vim.o.expandtab = true
	vim.opt.fillchars = { eob = " " }
	vim.o.ignorecase = true
	vim.o.infercase = true
	vim.opt.jumpoptions = {}
	vim.o.laststatus = 3
	vim.o.linebreak = true
	vim.o.mouse = "a"
	vim.o.number = true
	vim.o.preserveindent = true
	vim.o.pumheight = 10
	vim.o.relativenumber = true
	vim.o.shiftround = true
	vim.o.shiftwidth = 2
	vim.o.softtabstop = 2
	vim.opt.shortmess =
		vim.tbl_deep_extend("force", vim.opt.shortmess:get(), { s = true, I = false, c = true, C = true })
	vim.o.showmode = true
	vim.o.showcmd = false
	vim.o.signcolumn = "yes"
	vim.o.smartcase = true
	vim.o.hlsearch = true
	vim.o.smarttab = true
	vim.o.smartindent = true
	vim.o.splitbelow = true
	vim.o.splitright = true
	vim.o.tabstop = 2
	vim.o.timeout = false
	vim.o.title = true
	vim.o.undofile = true
	vim.o.updatetime = 150
	vim.o.virtualedit = "block"
	vim.o.wrap = false
	vim.o.writebackup = false
	vim.o.inccommand = "split"
	vim.o.scrolloff = 9
	vim.o.sidescrolloff = 8
	vim.o.grepprg = "rg --vimgrep --smart-case"
	vim.o.errorbells = false
	vim.o.autochdir = false
	vim.o.swapfile = false
	vim.o.backup = false
	vim.o.background = "dark"
	vim.o.foldenable = true
	vim.o.foldlevel = 99
	vim.o.foldlevelstart = 99
	vim.o.foldmethod = "indent"
	vim.o.winborder = "rounded"
	vim.o.guicursor = "a:block-blinkon0"
	vim.o.termguicolors = true
	vim.o.completeopt = "menu,menuone,noselect,popup"
	vim.o.autocomplete = true
	vim.o.complete = ".,w,b"

	vim.diagnostic.config({
		virtual_text = { current_line = true },
		signs = true,
		underline = true,
		update_in_insert = false,
		severity_sort = true,

		float = {
			border = "rounded",
			source = "if_many",
			header = "",
		},
	})
end

-- ============================================================
-- SECTION 2: KEYMAPS & AUTOCMDS
-- basic keymaps, basic autocmds
-- ============================================================
do
	vim.keymap.set("i", "jk", "<ESC>")
	vim.keymap.set("n", "H", "^")
	vim.keymap.set("n", "L", "$")
	vim.keymap.set("x", "H", "^")
	vim.keymap.set("x", "L", "$")
	vim.keymap.set("n", "<C-a>", "ggVG", { desc = "Select all" })

	vim.keymap.set("i", "<C-f>", "<Right>", { desc = "Move cursor right" })
	vim.keymap.set("i", "<C-b>", "<Left>", { desc = "Move cursor left" })
	vim.keymap.set("i", "<C-a>", "<C-o>^", { desc = "Move to beginning of line" })
	vim.keymap.set("i", "<C-e>", "<C-o>$", { desc = "Move to end of line" })

	vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
	vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })
	vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Move cursor down" })
	vim.keymap.set("x", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Move cursor down" })
	vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Move cursor up" })
	vim.keymap.set("x", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Move cursor up" })
	vim.keymap.set("n", "<leader>w", "<Cmd>w<CR>", { desc = "Save" })
	vim.keymap.set("n", "<leader>q", "<Cmd>confirm q<CR>", { desc = "Quit Window" })
	vim.keymap.set("n", "<leader>Q", "<Cmd>confirm qall<CR>", { desc = "Exit Window" })
	vim.keymap.set("n", "|", "<Cmd>vsplit<CR>", { desc = "Vertical Split" })
	vim.keymap.set("n", "\\", "<Cmd>split<CR>", { desc = "Horizontal Split" })

	vim.keymap.set("n", "<C-H>", "<C-w>h", { desc = "Move to left split" })
	vim.keymap.set("n", "<C-J>", "<C-w>j", { desc = "Move to below split" })
	vim.keymap.set("n", "<C-K>", "<C-w>k", { desc = "Move to above split" })
	vim.keymap.set("n", "<C-L>", "<C-w>l", { desc = "Move to right split" })
	vim.keymap.set("n", "<C-Up>", "<Cmd>resize -2<CR>", { desc = "Resize split up" })
	vim.keymap.set("n", "<C-Down>", "<Cmd>resize +2<CR>", { desc = "Resize split down" })
	vim.keymap.set("n", "<C-Left>", "<Cmd>vertical resize -2<CR>", { desc = "Resize split left" })
	vim.keymap.set("n", "<C-Right>", "<Cmd>vertical resize +2<CR>", { desc = "Resize split right" })

	vim.keymap.set("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
	vim.keymap.set("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })

	vim.keymap.set("v", "p", '"_dP', { noremap = true, silent = true })

	vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
	vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

	vim.keymap.set("n", "<leader>;", "q:", { desc = "Command line" })

	vim.keymap.set("n", "<C-q>", "<cmd>:copen<CR>", { desc = "Open quickfix list" })
	vim.keymap.set("n", "<leader>lq", function()
		vim.diagnostic.setqflist()
	end, { desc = "Open qflist" })
	vim.keymap.set("n", "<leader>ll", function()
		vim.diagnostic.setloclist()
	end, { desc = "Open loclist" })

	vim.keymap.del({ "n", "x" }, "gra", { silent = true })
	vim.keymap.del("n", "grx", { silent = true })
	vim.keymap.del("n", "gri", { silent = true })
	vim.keymap.del("n", "grn", { silent = true })
	vim.keymap.del("n", "grr", { silent = true })
	vim.keymap.del("n", "grt", { silent = true })

	vim.keymap.set("n", "<leader>,", function()
		local ns = vim.api.nvim_create_namespace("nvim.multicursor")
		vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	end, { desc = "Clear multicursors" })

	vim.keymap.set({ "i", "c" }, "<C-j>", function()
		if vim.fn.pumvisible() ~= 0 then
			return "<C-n>"
		end
		return "<C-j>"
	end, { expr = true })
	vim.keymap.set({ "i", "c" }, "<C-k>", function()
		if vim.fn.pumvisible() ~= 0 then
			return "<C-p>"
		end
		return "<C-k>"
	end, { expr = true })
	vim.keymap.set({ "i", "c" }, "<C-l>", function()
		if vim.fn.pumvisible() ~= 0 then
			return "<C-y>"
		end
		return "<C-l>"
	end, { expr = true })

	vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show diagnostics" })

	vim.api.nvim_create_autocmd("TextYankPost", {
		desc = "Highlight when yanking (copying) text",
		group = vim.api.nvim_create_augroup("popcorn-highlight-yank", { clear = true }),
		callback = function()
			vim.hl.hl_op()
		end,
	})

	vim.api.nvim_create_autocmd("BufReadPost", {
		callback = function(event)
			local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
			local lcount = vim.api.nvim_buf_line_count(event.buf)
			if mark[1] > 0 and mark[1] <= lcount then
				pcall(vim.api.nvim_win_set_cursor, 0, mark)
			end
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = {
			"checkhealth",
			"gitsigns-blame",
			"help",
			"lspinfo",
			"notify",
			"qf",
			"startuptime",
			"fugitive",
			"git",
			"vim",
			"noice",
		},
		callback = function(event)
			vim.bo[event.buf].buflisted = false
			vim.schedule(function()
				vim.keymap.set("n", "q", function()
					vim.cmd("close")
					pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
				end, {
					buffer = event.buf,
					silent = true,
					desc = "Quit buffer",
				})
				vim.keymap.set("n", "o", "<CR>", { buffer = event.buf, silent = true })
			end)
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "man" },
		callback = function(event)
			vim.bo[event.buf].buflisted = false
		end,
	})
end

-- ============================================================
-- SECTION 3: PLUGINS
-- use vim.pack
-- ============================================================

local function gh(repo)
	return "https://github.com/" .. repo
end

do
	vim.pack.add({ gh("lewis6991/gitsigns.nvim") })

	require("gitsigns").setup({
		signs = {
			add = { text = "+" },
			change = { text = "~" },
			delete = { text = "_" },
			topdelete = { text = "‾" },
			changedelete = { text = "~" },
		},

		on_attach = function(bufnr)
			local gitsigns = require("gitsigns")

			local function map(mode, lhs, rhs, opts)
				opts = opts or {}
				opts.buffer = bufnr
				vim.keymap.set(mode, lhs, rhs, opts)
			end

			-- Navigation
			map("n", "]g", function()
				gitsigns.nav_hunk("next")
			end, { desc = "Next Git hunk" })

			map("n", "[g", function()
				gitsigns.nav_hunk("prev")
			end, { desc = "Previous Git hunk" })

			map("n", "]G", function()
				gitsigns.nav_hunk("last")
			end, { desc = "Last Git hunk" })

			map("n", "[G", function()
				gitsigns.nav_hunk("first")
			end, { desc = "First Git hunk" })

			-- Stage
			map("n", "<leader>gs", gitsigns.stage_hunk, { desc = "Stage/Unstage Git hunk" })

			map("v", "<leader>gs", function()
				gitsigns.stage_hunk({
					vim.fn.line("."),
					vim.fn.line("v"),
				})
			end, { desc = "Stage/Unstage Git hunk" })

			map("n", "<leader>gS", gitsigns.stage_buffer, { desc = "Stage Git buffer" })

			-- Reset
			map("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset Git hunk" })

			map("v", "<leader>gr", function()
				gitsigns.reset_hunk({
					vim.fn.line("."),
					vim.fn.line("v"),
				})
			end, { desc = "Reset Git hunk" })

			map("n", "<leader>gR", gitsigns.reset_buffer, { desc = "Reset Git buffer" })

			-- Preview
			map("n", "<leader>gp", gitsigns.preview_hunk_inline, { desc = "Preview Git hunk inline" })

			map("n", "<leader>gq", gitsigns.setqflist, { desc = "Git quickfix list" })

			-- Blame
			map("n", "<leader>gl", gitsigns.blame, { desc = "View Git blame" })

			-- Diff
			map("n", "<leader>gd", gitsigns.diffthis, { desc = "View diff for current file" })

			-- Toggles
			map("n", "<leader>gT", gitsigns.toggle_current_line_blame, { desc = "Toggle Git line blame" })

			-- Text object
			map({ "o", "x" }, "ig", gitsigns.select_hunk, { desc = "Inside Git hunk" })
		end,
	})
end

do
	vim.pack.add({ gh("stevearc/conform.nvim") })

	require("conform").setup({
		notify_on_error = false,
		formatters_by_ft = {
			go = { "golangci-lint", "goimports" },
		},

		notify_on_error = false,
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "never",
		},
	})

	vim.keymap.set("", "<leader>lf", function()
		require("conform").format({
			async = true,
			lsp_format = "never",
		})
	end, {
		desc = "Format buffer",
	})
end

do
	vim.pack.add({ gh("mfussenegger/nvim-lint") })

	local lint = require("lint")

	lint.linters_by_ft = {
		go = { "golangcilint" },
	}

	vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
		group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
		callback = function()
			lint.try_lint()
		end,
	})
end

do
	vim.pack.add({ gh("stevearc/oil.nvim") })

	require("oil").setup({
		view_options = {
			show_hidden = true,
		},

		keymaps = {
			["<C-r>"] = "actions.refresh",
			["g?"] = { "actions.show_help", mode = "n" },
			["<CR>"] = "actions.select",
			["<C-v>"] = {
				"actions.select",
				opts = { vertical = true },
			},
			["<C-s>"] = {
				"actions.select",
				opts = { horizontal = true },
			},
			["<C-t>"] = {
				"actions.select",
				opts = { tab = true },
			},
			["<C-p>"] = "actions.preview",
			["q"] = { "actions.close", mode = "n" },
			["-"] = { "actions.parent", mode = "n" },
			["_"] = { "actions.open_cwd", mode = "n" },
			["="] = { "actions.select", mode = "n" },
			["`"] = { "actions.cd", mode = "n" },
			["g~"] = {
				"actions.cd",
				opts = { scope = "tab" },
				mode = "n",
			},
			["gs"] = { "actions.change_sort", mode = "n" },
			["gx"] = "actions.open_external",
			["g."] = { "actions.toggle_hidden", mode = "n" },
			["g\\"] = { "actions.toggle_trash", mode = "n" },
		},

		use_default_keymaps = false,
	})

	vim.keymap.set("n", "<Leader>e", function()
		require("oil").open()
	end, {
		desc = "Open folder in Oil",
	})

	vim.keymap.set("n", "<Leader>o", function()
		require("oil").open(vim.fn.getcwd())
	end, {
		desc = "Open folder (cwd) in Oil",
	})
end

do
	vim.pack.add({ gh("nvim-mini/mini.nvim") })
	require("mini.ai").setup({
		mappings = {
			around_next = "aa",
			inside_next = "ii",
		},
		n_lines = 500,
	})

	vim.keymap.set("n", "<leader>c", function()
		require("mini.bufremove").delete()
	end, {
		desc = "Close current buffer",
	})

	require("mini.trailspace").setup()
	require("mini.splitjoin").setup()
	require("mini.cmdline").setup()
	require("mini.git").setup({
		command = {
			split = "horizontal",
		},
	})

	local statusline = require("mini.statusline")
	statusline.setup({ use_icons = false })
	statusline.section_location = function()
		return "%2l:%-2v"
	end
end

do
	vim.pack.add({ gh("ibhagwan/fzf-lua") })
	local map = vim.keymap.set
	local fzf = require("fzf-lua")

	fzf.register_ui_select()

	fzf.setup({
		{
			"fzf-native",
			"border-fused",
			"hide",
		},
		winopts = {
			height = 0.55,
			width = 1,
			row = 1,
			col = 0,
			border = "none",
			title_pos = "left",
			treesitter = false,
			preview = {
				hidden = true,
				scrollbar = false,
				flip_columns = 120,
			},
		},
		oldfiles = {
			cwd_only = true,
		},
		fzf_opts = {
			["--cycle"] = true,
		},
		keymap = {
			builtin = {
				true,
				["<C-n>"] = "preview-page-down",
				["<C-p>"] = "preview-page-up",
				["<C-l>"] = "toggle-preview",
			},
			fzf = {
				true,
				["ctrl-n"] = "preview-page-down",
				["ctrl-p"] = "preview-page-up",
				["ctrl-d"] = "half-page-down",
				["ctrl-u"] = "half-page-up",
				["ctrl-l"] = "toggle-preview",
				["ctrl-q"] = "select-all+accept",
			},
		},
		fzf_colors = {
			true,
			bg = "-1",
			gutter = "-1",
		},
	})

	map("n", "<C-e>", function()
		fzf.live_grep_native()
	end, { desc = "Workspace symbols or grep" })

	map("n", "<C-f>", function()
		fzf.files()
	end, { desc = "Find files" })

	map("n", "<leader>/", function()
		fzf.grep_curbuf()
	end, { desc = "Find in current buffer" })

	map("n", "<leader>.", function()
		fzf.buffers()
	end, { desc = "Buffers" })

	map("n", "gr", function()
		fzf.grep_cword()
	end, { desc = "Grep cword" })

	map("v", "gr", function()
		fzf.grep_visual()
	end, { desc = "Find selection" })

	map("n", "<leader>gb", function()
		fzf.git_branches()
	end, { desc = "Git branches" })

	map("n", "<leader>gc", function()
		fzf.git_commits()
	end, { desc = "Git commits (repository)" })

	map("n", "<leader>gC", function()
		fzf.git_bcommits()
	end, { desc = "Git commits (current file)" })

	map("n", "<leader>gD", function()
		fzf.git_diff()
	end, { desc = "Git diff" })

	map("n", "<leader>gh", function()
		fzf.git_hunks()
	end, { desc = "Git hunks" })

	map("n", "<leader>gt", function()
		fzf.git_status()
	end, { desc = "Git status" })

	map("n", "<leader>gw", function()
		fzf.git_worktrees()
	end, { desc = "Git worktrees" })

	map("n", "<leader>gA", function()
		fzf.git_stash()
	end, { desc = "Git stash" })

	map("n", "<leader>ga", function()
		fzf.git_tags()
	end, { desc = "Git tags" })

	map("i", "<C-x><C-f>", function()
		fzf.complete_path()
	end, { desc = "Fuzzy complete path" })

	map("n", "<leader>f<CR>", function()
		fzf.resume()
	end, { desc = "Resume previous search" })

	map("n", "<leader>f'", function()
		fzf.marks()
	end, { desc = "Find marks" })

	map("n", "<leader>fa", function()
		fzf.files({ prompt = "Config> ", cwd = vim.fn.stdpath("config") })
	end, { desc = "Find config files" })

	map("n", "<leader>fb", function()
		fzf.buffers()
	end, { desc = "Find buffers" })

	map("n", "<leader>fc", function()
		fzf.commands()
	end, { desc = "Find commands" })

	map("n", "<leader>ff", function()
		fzf.files()
	end, { desc = "Find files" })

	map("n", "<leader>fh", function()
		fzf.helptags()
	end, { desc = "Find help" })

	map("n", "<leader>fk", function()
		fzf.keymaps({
			winopts = {
				preview = {
					layout = "horizontal",
					horizontal = "right:62%",
				},
			},
		})
	end, { desc = "Find keymaps" })

	map("n", "<leader>fm", function()
		fzf.marks()
	end, { desc = "Find marks" })

	map("n", "<leader>fM", function()
		fzf.manpages()
	end, { desc = "Find man" })

	map("n", "<leader>fo", function()
		fzf.oldfiles()
	end, { desc = "Find history" })

	map("n", "<leader>fr", function()
		fzf.registers()
	end, { desc = "Find registers" })

	map("n", '<leader>f"', function()
		fzf.registers()
	end, { desc = "Find registers" })

	map("n", "<leader>fT", function()
		fzf.colorschemes()
	end, { desc = "Find themes" })

	map("n", "<leader>fw", function()
		fzf.grep_project()
	end, { desc = "Find words" })

	map("n", "<leader>:", function()
		fzf.command_history()
	end, { desc = "Command history" })

	map("n", "<leader>fH", function()
		fzf.highlights()
	end, { desc = "Find highlights" })

	map("n", "<leader>fj", function()
		fzf.jumps()
	end, { desc = "Find jumps" })

	map("n", "<leader>fu", function()
		fzf.changes()
	end, { desc = "Find changes" })

	map("n", "<leader>fA", function()
		fzf.autocmds()
	end, { desc = "Find autocmds" })

	map("n", "<leader>fd", function()
		fzf.diagnostics_document()
	end, { desc = "Document diagnostics" })

	map("n", "<leader>fD", function()
		fzf.diagnostics_workspace()
	end, { desc = "Workspace diagnostics" })

	map("n", "<leader>fq", function()
		fzf.quickfix()
	end, { desc = "Find quickfix" })

	map("n", "<leader>fQ", function()
		fzf.quickfix_stack()
	end, { desc = "Find quickfix stack" })

	map("n", "<leader>ft", function()
		fzf.grep({
			search = [[\b(TODO|FIXME|NOTE|BUG|HACK|WARN|PERF|TEST|DEBUG|REVIEW|IDEA|OPTIMIZE|XXX)\b]],
			no_esc = true,
			prompt = "TODO> ",
		})
	end, { desc = "Find TODO" })

	map("n", "<leader>fg", function()
		fzf.vcs_files()
	end, { desc = "Search git files" })

	map("n", "<leader>f/", function()
		fzf.search_history()
	end, { desc = "Search history" })

	map("n", "<leader>fz", function()
		fzf.zoxide()
	end, { desc = "Find zoxide" })
end

do
	vim.pack.add({ gh("windwp/nvim-autopairs") })
	require("nvim-autopairs").setup()
end

do
	vim.pack.add({ { src = gh("kylechui/nvim-surround"), version = vim.version.range("^4.0.0") } })
	vim.g.nvim_surround_no_insert_mappings = true
	require("nvim-surround").setup({})
end

do
	vim.pack.add({ gh("christoomey/vim-tmux-navigator") })
end

-- ============================================================
-- SECTION 4: CUSTOM
-- keep center, jump, theme
-- ============================================================

do
	local stay_centered = {
		skip_filetypes = {},
		enabled = true,
		active = true,
		allow_scroll_move = true,
		disable_on_mouse = true,
	}

	local INSERT = "insert"
	local OTHER = "other"

	local function must_skip_file(skip_filetypes, current_type)
		if type(skip_filetypes) == "string" then
			return skip_filetypes == current_type
		end

		if type(skip_filetypes) == "table" then
			return vim.tbl_contains(skip_filetypes, current_type)
		end

		return false
	end

	local function center_cursor(mode)
		if not stay_centered.enabled or not stay_centered.active then
			return
		end

		if vim.bo.buftype == "terminal" then
			return
		end

		if must_skip_file(stay_centered.skip_filetypes, vim.bo.filetype) then
			return
		end

		local api = vim.api
		local fn = vim.fn

		local line = api.nvim_win_get_cursor(0)[1]

		-- Track last cursor line per window
		if vim.w.last_line == nil then
			vim.w.last_line = line
		end

		-- Allow manual scrolling without forcing cursor centering
		if stay_centered.allow_scroll_move then
			local scrolloff = vim.wo.scrolloff or vim.o.scrolloff
			local top = fn.line("w0") + scrolloff
			local bottom = fn.line("w$") - scrolloff

			if (line <= top and line > vim.w.last_line) or (line >= bottom and line < vim.w.last_line) then
				vim.w.last_line = line
				return
			end
		end

		if line ~= vim.w.last_line then
			if mode == INSERT then
				local seq = api.nvim_replace_termcodes("<C-o>zz", true, false, true)
				api.nvim_feedkeys(seq, "n", false)
			else
				vim.cmd("normal! zz")
			end

			vim.w.last_line = line
		end
	end

	local mouse_callback_stop

	local function mouse_callback(key)
		if not stay_centered.enabled then
			return
		end

		local termcodes = vim.api.nvim_replace_termcodes

		if key == termcodes("<LeftMouse>", true, false, true) then
			stay_centered.active = false
		elseif key == termcodes("<LeftRelease>", true, false, true) then
			vim.w.last_line = vim.api.nvim_win_get_cursor(0)[1]
			stay_centered.active = true
		end
	end

	local function start_mouse_callback()
		if stay_centered.disable_on_mouse and not mouse_callback_stop then
			mouse_callback_stop = vim.on_key(mouse_callback)
		end
	end

	local function stop_mouse_callback()
		if mouse_callback_stop then
			pcall(mouse_callback_stop)
			mouse_callback_stop = nil
		end
	end

	local function enable_centered()
		stay_centered.enabled = true
		start_mouse_callback()
		center_cursor(OTHER)
	end

	local function disable_centered()
		stay_centered.enabled = false
		stop_mouse_callback()
	end

	local function toggle_centered()
		if stay_centered.enabled then
			disable_centered()
		else
			enable_centered()
		end
	end

	local group = vim.api.nvim_create_augroup("StayCentered", { clear = true })

	vim.api.nvim_create_autocmd("CursorMovedI", {
		group = group,
		callback = function()
			center_cursor(INSERT)
		end,
	})

	vim.api.nvim_create_autocmd("CursorMoved", {
		group = group,
		callback = function()
			center_cursor(OTHER)
		end,
	})

	vim.api.nvim_create_autocmd("BufEnter", {
		group = group,
		callback = function()
			center_cursor(OTHER)
		end,
	})

	vim.api.nvim_create_user_command("StayCenteredEnable", enable_centered, {})
	vim.api.nvim_create_user_command("StayCenteredDisable", disable_centered, {})
	vim.api.nvim_create_user_command("StayCenteredToggle", toggle_centered, {})

	start_mouse_callback()
end

do
	local ns = vim.api.nvim_create_namespace("jumpchar")
	local labels = {}
	local max_targets
	local dim_priority = 150
	local label_priority = 300
	local label_order = {
		"a",
		"s",
		"d",
		"f",
		"j",
		"k",
		"l",
		";",
		"g",
		"h",
		"r",
		"e",
		"u",
		"i",
		"w",
		"o",
		"q",
		"p",
		"t",
		"y",
		"v",
		"n",
		"c",
		"m",
		"x",
		"z",
		"b",
	}
	local left_hand = {
		a = true,
		s = true,
		d = true,
		f = true,
		g = true,
		r = true,
		e = true,
		w = true,
		q = true,
		t = true,
		v = true,
		c = true,
		x = true,
		z = true,
		b = true,
	}
	local left_hand_labels = {}
	local right_hand_labels = {}

	for _, label in ipairs(label_order) do
		labels[#labels + 1] = label

		if left_hand[label] then
			left_hand_labels[#left_hand_labels + 1] = label
		else
			right_hand_labels[#right_hand_labels + 1] = label
		end
	end

	max_targets = #labels * #labels

	local function clear_marks(bufnr)
		if vim.api.nvim_buf_is_valid(bufnr) then
			vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
		end
	end

	local function get_visible_region()
		local win = vim.api.nvim_get_current_win()
		local bufnr = vim.api.nvim_get_current_buf()
		local top = vim.fn.line("w0")
		local bottom = vim.fn.line("w$")
		local lines = vim.api.nvim_buf_get_lines(bufnr, top - 1, bottom, false)

		return win, bufnr, top, lines
	end

	local function get_window_geometry(win)
		local pos = vim.fn.win_screenpos(win)

		return {
			top = pos[1],
			left = pos[2],
			bottom = pos[1] + vim.api.nvim_win_get_height(win) - 1,
			right = pos[2] + vim.api.nvim_win_get_width(win) - 1,
		}
	end

	local function is_visible_position(pos, geometry)
		return pos.row > 0
			and pos.col > 0
			and pos.row >= geometry.top
			and pos.row <= geometry.bottom
			and pos.col >= geometry.left
			and pos.col <= geometry.right
	end

	local function set_dim_mark(bufnr, lnum, start_col, end_col)
		if start_col >= end_col then
			return
		end

		vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, start_col, {
			end_row = lnum - 1,
			end_col = end_col,
			hl_group = "JumpCharDim",
			priority = dim_priority,
			strict = false,
		})
	end

	local function read_key()
		local ok, char = pcall(vim.fn.getcharstr)
		if not ok or char == nil or char == "" then
			return nil, nil
		end

		local key = vim.fn.keytrans(char)
		if key == "<Esc>" or key == "<C-c>" then
			return nil, nil
		end

		return char, key
	end

	local function generate_jump_labels(count)
		local jump_labels = {}

		if count <= #labels then
			for i = 1, count do
				jump_labels[i] = labels[i]
			end

			return jump_labels, 1
		end

		local function get_second_order(first)
			local opposite_hand_labels = left_hand[first] and right_hand_labels or left_hand_labels
			local same_hand_labels = left_hand[first] and left_hand_labels or right_hand_labels
			local second_order = {}

			for _, label in ipairs(opposite_hand_labels) do
				second_order[#second_order + 1] = label
			end

			for _, label in ipairs(same_hand_labels) do
				if label ~= first then
					second_order[#second_order + 1] = label
				end
			end

			second_order[#second_order + 1] = first

			return second_order
		end

		local second_orders = {}
		for _, first in ipairs(labels) do
			second_orders[first] = get_second_order(first)
		end

		local index = 1
		for round = 1, #labels do
			for _, first in ipairs(labels) do
				local second = second_orders[first][round]
				jump_labels[index] = first .. second
				index = index + 1
				if index > count then
					return jump_labels, 2
				end
			end
		end

		return jump_labels, 2
	end

	local function compare_targets(a, b, cursor_pos)
		local a_row_diff = a.row - cursor_pos.row
		local a_col_diff = a.screen_col - cursor_pos.col
		local b_row_diff = b.row - cursor_pos.row
		local b_col_diff = b.screen_col - cursor_pos.col
		local a_same_line = a_row_diff == 0
		local b_same_line = b_row_diff == 0

		if a_same_line ~= b_same_line then
			return a_same_line
		end

		if a_same_line and b_same_line then
			local a_col_distance = math.abs(a_col_diff)
			local b_col_distance = math.abs(b_col_diff)

			if a_col_distance ~= b_col_distance then
				return a_col_distance < b_col_distance
			end

			local a_forward = a_col_diff > 0
			local b_forward = b_col_diff > 0
			if a_forward ~= b_forward then
				return a_forward
			end
		end

		local a_forward = a_row_diff > 0 or (a_row_diff == 0 and a_col_diff > 0)
		local b_forward = b_row_diff > 0 or (b_row_diff == 0 and b_col_diff > 0)
		if a_forward ~= b_forward then
			return a_forward
		end

		local a_line_distance = math.abs(a_row_diff)
		local b_line_distance = math.abs(b_row_diff)
		if a_line_distance ~= b_line_distance then
			return a_line_distance < b_line_distance
		end

		local a_col_distance = math.abs(a_col_diff)
		local b_col_distance = math.abs(b_col_diff)
		if a_col_distance ~= b_col_distance then
			return a_col_distance < b_col_distance
		end

		if a.row ~= b.row then
			return a.row < b.row
		end

		return a.screen_col < b.screen_col
	end

	local function collect_targets(target_char)
		local win, bufnr, top, lines = get_visible_region()
		local geometry = get_window_geometry(win)
		local cursor = vim.api.nvim_win_get_cursor(win)
		local cursor_pos = vim.fn.screenpos(win, cursor[1], cursor[2] + 1)
		local targets = {}
		local needle = target_char:lower()
		local step = math.max(1, #target_char)

		for i, line in ipairs(lines) do
			local lnum = top + i - 1
			local haystack = line:lower()
			local start = 1

			while true do
				local col = haystack:find(needle, start, true)
				if not col then
					break
				end

				local target_col = col - 1
				local pos = vim.fn.screenpos(win, lnum, col)

				-- Skip folded or horizontally hidden matches and avoid wasting a label on the cursor.
				if is_visible_position(pos, geometry) and not (lnum == cursor[1] and target_col == cursor[2]) then
					targets[#targets + 1] = {
						line = lnum,
						col = target_col,
						row = pos.row,
						screen_col = pos.col,
						width = step,
					}
				end

				start = col + step
			end
		end

		table.sort(targets, function(a, b)
			return compare_targets(a, b, cursor_pos)
		end)

		if #targets > max_targets then
			for i = max_targets + 1, #targets do
				targets[i] = nil
			end
		end

		return bufnr, targets
	end

	local function render_dim(bufnr, top, lines, targets, target_width)
		clear_marks(bufnr)

		local targets_by_line = {}

		if targets then
			for _, target in ipairs(targets) do
				local line_targets = targets_by_line[target.line]
				if not line_targets then
					line_targets = {}
					targets_by_line[target.line] = line_targets
				end

				line_targets[#line_targets + 1] = target.col
			end
		end

		for i, line in ipairs(lines) do
			if line ~= "" then
				local lnum = top + i - 1
				local line_targets = targets_by_line[lnum]

				if not line_targets or #line_targets == 0 then
					set_dim_mark(bufnr, lnum, 0, #line)
				else
					table.sort(line_targets)

					local start_col = 0
					for _, target_col in ipairs(line_targets) do
						set_dim_mark(bufnr, lnum, start_col, target_col)
						start_col = math.max(start_col, target_col + target_width)
					end

					set_dim_mark(bufnr, lnum, start_col, #line)
				end
			end
		end
	end

	local function set_label_mark(bufnr, lnum, col, text)
		if text == "" then
			return
		end

		vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, col, {
			priority = label_priority,
			virt_text = { { text, "JumpCharLabel" } },
			virt_text_pos = "overlay",
		})
	end

	local function filter_targets(targets, active_prefix)
		if not active_prefix then
			return targets
		end

		local visible_targets = {}
		for _, target in ipairs(targets) do
			if target.label:sub(1, #active_prefix) == active_prefix then
				visible_targets[#visible_targets + 1] = target
			end
		end

		return visible_targets
	end

	local function render_targets(bufnr, top, lines, targets, active_prefix)
		local target_cols_by_line = {}

		for _, target in ipairs(targets) do
			local line_cols = target_cols_by_line[target.line]
			if not line_cols then
				line_cols = {}
				target_cols_by_line[target.line] = line_cols
			end

			line_cols[target.col] = true
		end

		for _, target in ipairs(targets) do
			if #target.label == 1 then
				set_label_mark(bufnr, target.line, target.col, target.label)
			elseif active_prefix then
				set_label_mark(bufnr, target.line, target.col, target.label:sub(#active_prefix + 1, #active_prefix + 1))
			else
				local line = lines[target.line - top + 1] or ""
				local line_cols = target_cols_by_line[target.line] or {}
				local second_col = target.col + target.width

				if second_col >= #line then
					set_label_mark(bufnr, target.line, target.col, target.label)
				else
					set_label_mark(bufnr, target.line, target.col, target.label:sub(1, 1))

					if not line_cols[second_col] then
						set_label_mark(bufnr, target.line, second_col, target.label:sub(2, 2))
					end
				end
			end
		end
	end

	local function render_state(bufnr, targets, target_width, active_prefix)
		local _, _, top, lines = get_visible_region()
		local visible_targets = filter_targets(targets, active_prefix)

		render_dim(bufnr, top, lines, visible_targets, target_width)
		render_targets(bufnr, top, lines, visible_targets, active_prefix)
		vim.cmd.redraw()
	end

	local function has_matching_prefix(targets, prefix)
		for _, target in ipairs(targets) do
			if target.label:sub(1, #prefix) == prefix then
				return true
			end
		end

		return false
	end

	local function select_target(bufnr, targets, label_length, target_width)
		local _, first_key = read_key()
		if not first_key or #first_key ~= 1 then
			return nil
		end

		local wanted = first_key:lower()
		if label_length == 2 then
			if not has_matching_prefix(targets, wanted) then
				return nil
			end

			render_state(bufnr, targets, target_width, wanted)

			local _, second_key = read_key()
			if not second_key or #second_key ~= 1 then
				return nil
			end

			wanted = wanted .. second_key:lower()
		end

		for _, target in ipairs(targets) do
			if target.label == wanted then
				return target
			end
		end

		return nil
	end

	local function jump_to(target)
		vim.api.nvim_win_set_cursor(0, { target.line, target.col })
	end

	local function jump()
		local _, bufnr, top, lines = get_visible_region()

		render_dim(bufnr, top, lines)
		vim.cmd.redraw()

		local target_char = read_key()
		if not target_char then
			clear_marks(bufnr)
			vim.cmd.redraw()
			return
		end

		local targets
		bufnr, targets = collect_targets(target_char)
		if #targets == 0 then
			clear_marks(bufnr)
			vim.cmd.redraw()
			return
		end

		local jump_labels, label_length = generate_jump_labels(#targets)
		for i, label in ipairs(jump_labels) do
			targets[i].label = label
		end

		render_state(bufnr, targets, #target_char)

		local selected = select_target(bufnr, targets, label_length, #target_char)

		clear_marks(bufnr)
		vim.cmd.redraw()

		if selected then
			jump_to(selected)
		end
	end

	vim.keymap.set({ "n", "x" }, "s", jump, {
		desc = "Jump to visible character",
		silent = true,
	})

	vim.keymap.set("o", "f", jump, {
		desc = "Jump to visible character",
		silent = true,
	})
end

do
	-- Accent colors
	local accents = {
		red = "#F38BA8",
		coral = "#FF6B6B",
		rose = "#FF758F",
		pink = "#F5C2E7",
		lavender = "#C9A0FF",
		violet = "#A998F0",
		blue = "#89B4FA",
		cyan = "#64B8B4",
		mint = "#7CE0C2",
		green = "#A6E3A1",
		lime = "#9ACD5A",
		yellow = "#F9E2AF",
		peach = "#FFB07C",
		orange = "#FF8E29",
	}

	-- Theme colors
	local colors = {
		accent = accents.yellow,
		white = "#CDD6F4",
		light_gray = "#A6A6A6",
		gray = "#6C7086",
		ghost = "#4D4D4D",
		dark_gray = "#282828",
		dark = "#141414",
		diff_add = "#273C29",
		diff_change = "#4D4322",
		diff_delete = "#492523",
		diff_text = "#857131",
		visual = "#2E3A46",
	}

	-- Highlight helper
	local function hl(name, val)
		vim.api.nvim_set_hl(0, name, val)
	end

	-- Apply colorscheme
	local function apply_colorscheme()
		vim.o.background = "dark"
		vim.g.colors_name = "silentium"

		vim.cmd.highlight("clear")

		if vim.fn.has("syntax_on") then
			vim.cmd.syntax("reset")
		end

		hl("@constant.html", { fg = colors.light_gray })
		hl("@tag", { fg = colors.accent })
		hl("@tag.attribute", { link = "Normal" })
		hl("@tag.builtin", { fg = colors.accent })
		hl("@tag.delimiter", { link = "Normal" })
		hl("@variable", { link = "Normal" })

		hl("Added", { fg = accents.green })
		hl("Changed", { fg = accents.yellow })
		hl("ColorColumn", { bg = colors.dark_gray })
		hl("Comment", { fg = colors.gray })
		hl("Conceal", { fg = colors.ghost })
		hl("Constant", { link = "Normal" })
		hl("CursorColumn", { bg = colors.dark_gray })
		hl("CursorLine", { bg = colors.dark_gray })
		hl("Delimiter", { link = "Normal" })

		hl("DiagnosticError", { fg = accents.red })
		hl("DiagnosticHint", { fg = accents.blue })
		hl("DiagnosticInfo", { fg = accents.cyan })
		hl("DiagnosticOk", { fg = accents.green })
		hl("DiagnosticUnderlineError", { underline = true, sp = accents.red })
		hl("DiagnosticUnderlineHint", { underline = true, sp = accents.blue })
		hl("DiagnosticUnderlineInfo", { underline = true, sp = accents.cyan })
		hl("DiagnosticUnderlineOk", { underline = true, sp = accents.green })
		hl("DiagnosticUnderlineWarn", { underline = true, sp = accents.yellow })
		hl("DiagnosticWarn", { fg = accents.yellow })

		hl("DiffAdd", { bg = colors.diff_add })
		hl("DiffChange", { bg = colors.diff_change })
		hl("DiffDelete", { bg = colors.diff_delete })
		hl("DiffText", { bg = colors.diff_text })

		hl("Directory", { fg = colors.accent })
		hl("Error", { bg = accents.red })
		hl("ErrorMsg", { fg = accents.red })
		hl("FloatShadow", { bg = colors.gray, blend = 80 })
		hl("FloatShadowThrough", { bg = colors.gray, blend = 100 })
		hl("Folded", { bg = colors.dark_gray, fg = colors.gray })

		hl("FzfLuaCursorLine", { bg = colors.dark_gray })
		hl("FzfLuaFzfMatch", { fg = accents.blue, bold = true })
		hl("FzfLuaFzfQuery", { fg = colors.white, bold = true })
		hl("FzfLuaFzfPrompt", { fg = accents.blue, bold = true })
		hl("FzfLuaHeaderText", { fg = accents.yellow, bold = true })
		hl("FzfLuaSearch", {
			bg = colors.dark_gray,
			fg = colors.accent,
			bold = true,
		})

		hl("Function", { link = "Normal" })
		hl("Identifier", { link = "Normal" })
		hl("JumpCharDim", { fg = colors.gray })
		hl("JumpCharLabel", { fg = accents.green })
		hl("Keyword", { fg = colors.accent })
		hl("LineNr", { fg = colors.light_gray })
		hl("LineNrBelow", { fg = colors.gray })
		hl("MatchParen", { bg = colors.dark_gray })
		hl("ModeMsg", { fg = accents.green })
		hl("MoreMsg", { fg = accents.blue })
		hl("NonText", { fg = colors.ghost })

		hl("Normal", { bg = colors.dark, fg = colors.white })
		hl("NormalFloat", { bg = colors.dark_gray, fg = colors.white })
		hl("OkMsg", { fg = accents.green })
		hl("Operator", { link = "Normal" })

		hl("Pmenu", { bg = colors.dark_gray })
		hl("PmenuMatch", { fg = colors.accent })
		hl("PmenuMatchSel", { fg = colors.accent, bold = true })
		hl("PmenuSel", { fg = colors.accent, bold = true })
		hl("PmenuThumb", { bg = colors.gray })

		hl("PreProc", { link = "Normal" })
		hl("Question", { fg = colors.accent })
		hl("QuickFixLine", { bg = colors.dark_gray })
		hl("Removed", { fg = accents.red })
		hl("SignColumn", { fg = colors.light_gray })
		hl("Special", { link = "Normal" })
		hl("SpecialKey", { fg = colors.ghost })

		hl("SpellBad", { undercurl = true, sp = accents.red })
		hl("SpellCap", { undercurl = true, sp = accents.yellow })
		hl("SpellLocal", { undercurl = true, sp = accents.green })
		hl("SpellRare", { undercurl = true, sp = accents.blue })

		hl("Statement", { fg = colors.accent })
		hl("StatusLine", { bg = colors.ghost, fg = colors.white })
		hl("StatusLineNC", { bg = colors.dark_gray, fg = colors.white })
		hl("String", { fg = accents.green })
		hl("TabLineSel", { fg = colors.white })
		hl("Title", { fg = colors.white })
		hl("Todo", { link = "Normal" })
		hl("Type", { link = "Normal" })
		hl("Visual", { bg = colors.visual })
		hl("WarningMsg", { fg = accents.yellow })
		hl("WinBar", { bg = colors.accent, fg = colors.dark })
		hl("WinBarNC", { bg = colors.accent, fg = colors.dark })
		hl("WinSeparator", { fg = colors.gray })

		vim.api.nvim_exec_autocmds("ColorScheme", {
			modeline = false,
			pattern = vim.g.colors_name,
		})
	end

	-- Initialize colorscheme
	apply_colorscheme()
end

do
	local transparent_opts = {
		groups = {
			"Normal",
			"NormalNC",
			"Comment",
			"Constant",
			"Special",
			"Identifier",
			"Statement",
			"PreProc",
			"Type",
			"Underlined",
			"Todo",
			"String",
			"Function",
			"Conditional",
			"Repeat",
			"Operator",
			"Structure",
			"LineNr",
			"NonText",
			"SignColumn",
			"CursorLine",
			"CursorLineNr",
			"StatusLine",
			"StatusLineNC",
			"EndOfBuffer",
			"NormalFloat",
			"FloatBorder",
			"FloatTitle",
			"WinSeparator",
			"Pmenu",
			"PmenuSel",
			"PmenuMatchSel",
			"PmenuSbar",
			"PmenuThumb",
			"FoldColumn",
			"Folded",
		},
		extra_groups = {
			"MiniStatuslineModeNormal",
			"MiniStatuslineModeVisual",
			"MiniStatuslineDevinfo",
			"MiniStatuslineModeOther",
			"MiniStatuslineFileinfo",
			"MiniStatuslineModeCommand",
			"MiniStatuslineModeInsert",
			"MiniStatuslineFileName",
			"MiniStatuslineInactive",
			"MiniStatuslineModeReplace",
		},
		exclude_groups = {},
		on_clear = function() end,
	}

	local transparent_group = vim.api.nvim_create_augroup("UserThemeTransparent", { clear = true })

	local function transparent_groups()
		local groups = vim.list_extend(vim.deepcopy(transparent_opts.groups), transparent_opts.extra_groups)

		local excluded = {}

		for _, group in ipairs(transparent_opts.exclude_groups) do
			excluded[group] = true
		end

		return vim.tbl_filter(function(group)
			return not excluded[group]
		end, groups)
	end

	local function clear_group_bg(group)
		local ok, group_hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })

		if not ok then
			return
		end

		group_hl.bg = nil
		group_hl.ctermbg = nil

		vim.api.nvim_set_hl(0, group, group_hl)
	end

	local function clear_transparent()
		for _, group in ipairs(transparent_groups()) do
			clear_group_bg(group)
		end

		transparent_opts.on_clear()
	end

	vim.api.nvim_create_autocmd("ColorScheme", {
		group = transparent_group,
		callback = clear_transparent,
	})

	-- Initialize
	clear_transparent()
end

do
	local H = {}

	local lazygit = {
		buf = -1,
		win = -1,
	}

	local tab_states = {}

	function H.is_valid_buf(buf)
		return type(buf) == "number" and buf > 0 and vim.api.nvim_buf_is_valid(buf)
	end

	function H.is_valid_win(win)
		return type(win) == "number" and win > 0 and vim.api.nvim_win_is_valid(win)
	end

	function H.is_terminal_buf(buf)
		return H.is_valid_buf(buf) and vim.bo[buf].buftype == "terminal"
	end

	function H.is_managed_shell_buf(buf)
		if not H.is_terminal_buf(buf) then
			return false
		end

		local role = vim.b[buf].core_terminal_role
		return role == "main" or role == "aux"
	end

	function H.is_terminal_mode()
		return vim.api.nvim_get_mode().mode:sub(1, 1) == "t"
	end

	function H.run_after_terminal_mode(fn)
		if H.is_terminal_mode() then
			local keys = vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true)
			vim.api.nvim_feedkeys(keys, "n", false)
			vim.schedule(fn)
			return
		end

		fn()
	end

	function H.current_tabpage()
		return vim.api.nvim_get_current_tabpage()
	end

	function H.tab_state()
		local tabpage = H.current_tabpage()
		tab_states[tabpage] = tab_states[tabpage]
			or {
				main_buf = -1,
				main_win = -1,
				aux_bufs = {},
				hidden_layout = nil,
			}

		return tab_states[tabpage]
	end

	function H.filter_terminal_buffers(buffers)
		local valid = {}
		local seen = {}

		for _, buf in ipairs(buffers or {}) do
			if H.is_terminal_buf(buf) and not seen[buf] then
				valid[#valid + 1] = buf
				seen[buf] = true
			end
		end

		return valid
	end

	function H.sync_aux_buffers(state)
		local filtered = {}
		local seen = {}

		for _, buf in ipairs(state.aux_bufs) do
			if H.is_terminal_buf(buf) and buf ~= state.main_buf and not seen[buf] then
				filtered[#filtered + 1] = buf
				seen[buf] = true
			end
		end

		state.aux_bufs = filtered
	end

	function H.cleanup_state(state)
		if not H.is_terminal_buf(state.main_buf) then
			state.main_buf = -1
			state.main_win = -1
		elseif not H.is_valid_win(state.main_win) or vim.api.nvim_win_get_buf(state.main_win) ~= state.main_buf then
			state.main_win = -1
		end

		H.sync_aux_buffers(state)

		if state.hidden_layout then
			state.hidden_layout.main_buf = H.is_terminal_buf(state.hidden_layout.main_buf)
					and state.hidden_layout.main_buf
				or -1
			state.hidden_layout.aux_bufs = H.filter_terminal_buffers(state.hidden_layout.aux_bufs)

			if state.hidden_layout.main_buf == -1 and #state.hidden_layout.aux_bufs == 0 then
				state.hidden_layout = nil
			end
		end
	end

	function H.set_shell_role(buf, role)
		vim.b[buf].core_terminal_managed = true
		vim.b[buf].core_terminal_role = role
	end

	function H.apply_terminal_opts(buf, win)
		vim.bo[buf].buflisted = false
		vim.bo[buf].bufhidden = "hide"

		local target_win = win or vim.api.nvim_get_current_win()
		vim.api.nvim_set_option_value("number", false, { win = target_win })
		vim.api.nvim_set_option_value("relativenumber", false, { win = target_win })
		vim.api.nvim_set_option_value("signcolumn", "no", { win = target_win })
		vim.api.nvim_set_option_value("spell", false, { win = target_win })
	end

	function H.open_top_split()
		local total_height = 0
		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			local config = vim.api.nvim_win_get_config(win)
			if config.relative == "" then
				local pos = vim.api.nvim_win_get_position(win)
				total_height = math.max(total_height, pos[1] + vim.api.nvim_win_get_height(win))
			end
		end

		local target_height = math.max(1, math.floor(total_height / 2))

		vim.cmd("topleft split")

		local win = vim.api.nvim_get_current_win()
		vim.api.nvim_win_set_height(win, target_height)

		return win
	end

	function H.open_right_split()
		vim.cmd("rightbelow vsplit")
		return vim.api.nvim_get_current_win()
	end

	function H.is_managed_shell_win(win)
		if not H.is_valid_win(win) then
			return false
		end

		local config = vim.api.nvim_win_get_config(win)
		if config.relative ~= "" then
			return false
		end

		return H.is_managed_shell_buf(vim.api.nvim_win_get_buf(win))
	end

	function H.tab_terminal_windows()
		local wins = {}

		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			if H.is_managed_shell_win(win) then
				wins[#wins + 1] = win
			end
		end

		table.sort(wins, function(a, b)
			local pos_a = vim.api.nvim_win_get_position(a)
			local pos_b = vim.api.nvim_win_get_position(b)

			if pos_a[1] == pos_b[1] then
				return pos_a[2] < pos_b[2]
			end

			return pos_a[1] < pos_b[1]
		end)

		return wins
	end

	function H.sync_visible_shell_state(state)
		local wins = H.tab_terminal_windows()
		if #wins == 0 then
			return false
		end

		local main_buf = state.main_buf
		local buffers = {}
		local seen = {}
		local main_win = -1

		for _, win in ipairs(wins) do
			local buf = vim.api.nvim_win_get_buf(win)
			if not seen[buf] then
				buffers[#buffers + 1] = buf
				seen[buf] = true
			end
		end

		if not H.is_terminal_buf(main_buf) or not seen[main_buf] then
			main_buf = buffers[1]
		end

		for _, win in ipairs(wins) do
			if vim.api.nvim_win_get_buf(win) == main_buf then
				main_win = win
				break
			end
		end

		local aux_bufs = {}
		for _, buf in ipairs(buffers) do
			if buf ~= main_buf then
				aux_bufs[#aux_bufs + 1] = buf
			end
		end

		state.main_buf = main_buf
		state.main_win = main_win
		state.aux_bufs = aux_bufs

		return true
	end

	function H.capture_layout(state)
		H.cleanup_state(state)

		if not H.sync_visible_shell_state(state) then
			return nil
		end

		return {
			main_buf = state.main_buf,
			aux_bufs = vim.deepcopy(state.aux_bufs),
		}
	end

	function H.hide_terminal_window(win)
		if not H.is_valid_win(win) then
			return
		end

		local buf = vim.api.nvim_win_get_buf(win)
		local state = H.tab_state()
		H.cleanup_state(state)

		if state.main_win == win then
			state.main_win = -1
		end

		if lazygit.win == win then
			lazygit.win = -1
		end

		if buf == state.main_buf then
			state.hidden_layout = nil
		else
			local remaining = {}
			for _, item in ipairs(state.aux_bufs) do
				if item ~= buf then
					remaining[#remaining + 1] = item
				end
			end
			state.aux_bufs = remaining

			if state.hidden_layout then
				local aux = {}
				for _, item in ipairs(state.hidden_layout.aux_bufs or {}) do
					if item ~= buf then
						aux[#aux + 1] = item
					end
				end
				state.hidden_layout.aux_bufs = aux
			end
		end

		vim.api.nvim_win_hide(win)
	end

	function H.hide_shell_windows(state)
		H.cleanup_state(state)

		local wins = H.tab_terminal_windows()
		if #wins == 0 then
			return false
		end

		H.sync_visible_shell_state(state)
		state.hidden_layout = H.capture_layout(state)

		for _, win in ipairs(wins) do
			local buf = vim.api.nvim_win_get_buf(win)
			if buf == state.main_buf then
				state.main_win = -1
			end
			vim.api.nvim_win_hide(win)
		end

		return true
	end

	function H.restore_shell_windows(state)
		H.cleanup_state(state)

		local layout = state.hidden_layout
		if not layout then
			return false
		end

		local main_buf = layout.main_buf
		if not H.is_terminal_buf(main_buf) then
			state.hidden_layout = nil
			return false
		end

		local aux_bufs = H.filter_terminal_buffers(layout.aux_bufs)
		state.hidden_layout = nil

		local main_win = H.open_top_split()
		vim.api.nvim_win_set_buf(main_win, main_buf)
		H.apply_terminal_opts(main_buf, main_win)
		state.main_buf = main_buf
		state.main_win = main_win

		local restored_aux = {}
		for _, buf in ipairs(aux_bufs) do
			if buf ~= main_buf then
				local win = H.open_right_split()
				vim.api.nvim_win_set_buf(win, buf)
				H.apply_terminal_opts(buf, win)
				restored_aux[#restored_aux + 1] = buf
			end
		end

		state.aux_bufs = restored_aux
		vim.api.nvim_set_current_win(main_win)
		vim.cmd.startinsert()

		return true
	end

	function H.create_shell_buffer(role)
		vim.cmd.terminal()

		local buf = vim.api.nvim_get_current_buf()
		local win = vim.api.nvim_get_current_win()
		H.set_shell_role(buf, role)
		H.apply_terminal_opts(buf, win)
		H.set_terminal_keymaps(buf)

		return buf, win
	end

	function H.ensure_main_shell(state)
		local win = H.open_top_split()

		if H.is_terminal_buf(state.main_buf) then
			vim.api.nvim_win_set_buf(win, state.main_buf)
			H.apply_terminal_opts(state.main_buf, win)
			state.main_win = win
		else
			local buf, term_win = H.create_shell_buffer("main")
			state.main_buf = buf
			state.main_win = term_win
		end

		vim.cmd.startinsert()
	end

	function H.open_aux_shell()
		local state = H.tab_state()
		H.cleanup_state(state)

		H.open_right_split()
		local buf = H.create_shell_buffer("aux")

		state.aux_bufs[#state.aux_bufs + 1] = buf
		H.sync_aux_buffers(state)

		vim.cmd.startinsert()
	end

	function H.float_config()
		local width = vim.o.columns
		local height = vim.o.lines - vim.o.cmdheight

		local win_width = math.max(20, math.floor(width * 0.85))
		local win_height = math.max(8, math.floor(height * 0.85))

		return {
			relative = "editor",
			width = win_width,
			height = win_height,
			row = math.floor((height - win_height) / 2),
			col = math.floor((width - win_width) / 2),
			style = "minimal",
			border = "none",
		}
	end

	function H.open_lazygit()
		local buf = lazygit.buf
		if not H.is_valid_buf(buf) then
			buf = vim.api.nvim_create_buf(false, true)
			vim.bo[buf].bufhidden = "wipe"
		end

		local win = vim.api.nvim_open_win(buf, true, H.float_config())
		lazygit.buf = buf
		lazygit.win = win

		if not H.is_terminal_buf(buf) then
			vim.fn.termopen({ "lazygit" })
			lazygit.buf = vim.api.nvim_get_current_buf()
			lazygit.win = vim.api.nvim_get_current_win()
			vim.b[lazygit.buf].core_terminal_managed = true
			vim.b[lazygit.buf].core_terminal_role = "lazygit"
			H.apply_terminal_opts(lazygit.buf, lazygit.win)
			H.set_terminal_keymaps(lazygit.buf)
			vim.api.nvim_create_autocmd("TermClose", {
				buffer = lazygit.buf,
				once = true,
				callback = function()
					if H.is_valid_win(lazygit.win) then
						vim.api.nvim_win_close(lazygit.win, true)
					end
					lazygit.buf = -1
					lazygit.win = -1
				end,
			})
		else
			H.apply_terminal_opts(lazygit.buf, lazygit.win)
		end

		vim.cmd.startinsert()
	end

	function H.set_terminal_keymaps(buf)
		local opts = { buffer = buf, silent = true }

		vim.keymap.set("t", "<C-y>", function()
			if vim.b[buf].core_terminal_role == "lazygit" then
				return
			end
			H.run_after_terminal_mode(H.open_aux_shell)
		end, opts)
		vim.keymap.set("t", "<C-h>", "<Cmd>wincmd h<CR>", opts)
		vim.keymap.set("t", "<C-j>", "<Cmd>wincmd j<CR>", opts)
		vim.keymap.set("t", "<C-k>", "<Cmd>wincmd k<CR>", opts)
		vim.keymap.set("t", "<C-l>", "<Cmd>wincmd l<CR>", opts)
		vim.keymap.set("n", "q", function()
			H.hide_terminal_window(vim.api.nvim_get_current_win())
		end, opts)
	end

	local function toggle_terminal()
		local state = H.tab_state()
		H.cleanup_state(state)

		if H.hide_shell_windows(state) then
			return
		end

		if H.restore_shell_windows(state) then
			return
		end

		H.ensure_main_shell(state)
	end

	local function toggle_lazygit()
		if vim.fn.executable("lazygit") ~= 1 then
			vim.notify("Lazygit not found", vim.log.levels.ERROR)
			return
		end

		if H.is_valid_win(lazygit.win) then
			H.hide_terminal_window(lazygit.win)
			return
		end

		H.open_lazygit()
	end

	vim.keymap.set("n", "<C-s>", toggle_terminal, { desc = "Terminal" })
	vim.keymap.set("t", "<C-s>", function()
		H.run_after_terminal_mode(toggle_terminal)
	end, { desc = "Terminal" })
	vim.keymap.set("n", "<leader>gg", toggle_lazygit, { desc = "Lazygit" })

	vim.api.nvim_create_autocmd("TabClosed", {
		callback = function(args)
			local tabpage = tonumber(args.file)
			if tabpage then
				tab_states[tabpage] = nil
			end
		end,
	})
end

do
	local uv = vim.uv

	local session_dir = vim.fn.stdpath("state") .. "/sessions/"

	local function encode_path(path)
		return path:gsub("[\\/:]+", "%%")
	end

	local function decode_path(name)
		local path = name:gsub("%%", "/")

		if jit and jit.os:find("Windows") then
			path = path:gsub("^(%w)/", "%1:/")
		end

		return path
	end

	local function current_session()
		return session_dir .. encode_path(vim.fn.getcwd()) .. ".vim"
	end

	local function has_file_buffer()
		for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
			if
				vim.api.nvim_buf_is_loaded(bufnr)
				and vim.bo[bufnr].buftype == ""
				and vim.api.nvim_buf_get_name(bufnr) ~= ""
				and not vim.tbl_contains({ "gitcommit", "gitrebase", "jj" }, vim.bo[bufnr].filetype)
			then
				return true
			end
		end

		return false
	end

	local function list_sessions()
		local sessions = vim.fn.glob(session_dir .. "*.vim", true, true)

		table.sort(sessions, function(a, b)
			local stat_a = uv.fs_stat(a)
			local stat_b = uv.fs_stat(b)

			if not stat_a or not stat_b then
				return stat_a ~= nil
			end

			return stat_a.mtime.sec > stat_b.mtime.sec
		end)

		return sessions
	end

	local function session_item(file)
		local name = vim.fn.fnamemodify(file, ":t:r")
		local dir = decode_path(name)

		return {
			file = file,
			dir = dir,
			label = vim.fn.fnamemodify(dir, ":p:~"),
		}
	end

	local function source_session(file)
		if not file or vim.fn.filereadable(file) == 0 then
			vim.notify("Session not found", vim.log.levels.WARN)
			return
		end

		vim.api.nvim_exec_autocmds("User", { pattern = "CoreSessionLoadPre" })
		vim.cmd("silent! source " .. vim.fn.fnameescape(file))
		vim.api.nvim_exec_autocmds("User", { pattern = "CoreSessionLoadPost" })
	end

	local function load_session(item)
		if not item then
			return
		end

		if vim.fn.isdirectory(item.dir) == 1 then
			vim.fn.chdir(item.dir)
		end

		source_session(item.file)
	end

	local function save_session()
		if not has_file_buffer() then
			return
		end

		vim.fn.mkdir(session_dir, "p")
		vim.api.nvim_exec_autocmds("User", { pattern = "CoreSessionSavePre" })
		vim.cmd("mksession! " .. vim.fn.fnameescape(current_session()))
		vim.api.nvim_exec_autocmds("User", { pattern = "CoreSessionSavePost" })
	end

	local function load()
		source_session(current_session())
	end

	local function load_last()
		source_session(list_sessions()[1])
	end

	local function select_session()
		local items = vim.tbl_map(session_item, list_sessions())

		if vim.tbl_isempty(items) then
			vim.notify("No sessions found", vim.log.levels.WARN)
			return
		end

		vim.ui.select(items, {
			prompt = "Select a session: ",
			format_item = function(item)
				return item.label
			end,
		}, load_session)
	end

	local function start_session()
		local group = vim.api.nvim_create_augroup("core_session", { clear = true })

		vim.opt.sessionoptions = {
			"buffers",
			"curdir",
			"folds",
			"globals",
			"help",
			"localoptions",
			"tabpages",
			"terminal",
			"winsize",
			"winpos",
		}

		vim.keymap.set("n", "<leader>ss", load, { desc = "Restore current session" })
		vim.keymap.set("n", "<leader>sl", load_last, { desc = "Restore last session" })
		vim.keymap.set("n", "<leader>sS", select_session, { desc = "Select session" })

		vim.api.nvim_create_autocmd("VimLeavePre", {
			group = group,
			callback = save_session,
		})
	end

	start_session()
end

-- ============================================================
-- SECTION 5: TREESITTER
-- Parser installation, syntax highlighting, folds, indentation
-- ============================================================
do
	vim.pack.add({ { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" } })

	local parsers =
		{ "bash", "c", "diff", "html", "lua", "luadoc", "markdown", "markdown_inline", "query", "vim", "vimdoc" }
	require("nvim-treesitter").install(parsers)

	local function treesitter_try_attach(buf, language)
		if not vim.api.nvim_buf_is_valid(buf) then
			return
		end
		if not vim.treesitter.language.add(language) then
			return
		end
		-- vim.treesitter.start(buf, language)

		vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.wo.foldmethod = "expr"

		local has_indent_query = vim.treesitter.query.get(language, "indents") ~= nil

		if has_indent_query then
			vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end

	local available_parsers = require("nvim-treesitter").get_available()
	vim.api.nvim_create_autocmd("FileType", {
		callback = function(args)
			local buf, filetype = args.buf, args.match

			local language = vim.treesitter.language.get_lang(filetype)
			if not language then
				return
			end

			local installed_parsers = require("nvim-treesitter").get_installed("parsers")

			if vim.tbl_contains(installed_parsers, language) then
				treesitter_try_attach(buf, language)
			elseif vim.tbl_contains(available_parsers, language) then
				require("nvim-treesitter").install(language):await(function()
					treesitter_try_attach(buf, language)
				end)
			else
				treesitter_try_attach(buf, language)
			end
		end,
	})
end

do
	vim.pack.add({ gh("stevearc/aerial.nvim") })
	require("aerial").setup({
		attach_mode = "global",
		layout = { min_width = { 40, 0.2 } },
		show_guides = true,
		filter_kind = false,
		guides = {
			mid_item = "├ ",
			last_item = "└ ",
			nested_top = "│ ",
			whitespace = "  ",
		},
	})

	vim.keymap.set("n", "<leader>ls", function()
		require("aerial").fzf_lua_picker()
	end, { desc = "Symbols outline" })
	vim.keymap.set("n", "<leader>lS", function()
		require("aerial").toggle()
	end, { desc = "Symbols outline" })
end

do
	require("vim._core.ui2").enable()
end
