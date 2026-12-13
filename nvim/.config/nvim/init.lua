-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================
do
	vim.loader.enable()
	vim.g.mapleader = " "
	vim.g.maplocalleader = " "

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

	vim.keymap.set("n", "gm", function()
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
	vim.pack.add({ gh("zykowal/mini.nvim") })
	require("mini.ai").setup({ n_lines = 500 })

	vim.keymap.set("n", "<leader>c", function()
		require("mini.bufremove").delete()
	end, {
		desc = "Close current buffer",
	})

	require("mini.base").setup()
	require("mini.center").setup()
	require("mini.trailspace").setup()
	require("mini.splitjoin").setup()
	require("mini.cmdline").setup()
	require("mini.git").setup({
		command = {
			split = "horizontal",
		},
	})

  vim.keymap.set({ "n", "x" }, "s", function()
    require("mini.jumpchar").jump()
  end, { desc = "Jump to visible character", silent = true })

  vim.keymap.set("o", "f", function()
    require("mini.jumpchar").jump()
  end, { desc = "Jump to visible character", silent = true })

  require("mini.session").setup()
  vim.keymap.set("n", "<leader>ss", require("mini.session").load, { desc = "Restore current session" })
  vim.keymap.set("n", "<leader>sl", require("mini.session").load_last, { desc = "Restore last session" })
  vim.keymap.set("n", "<leader>sS", require("mini.session").select, { desc = "Select session" })

 	require("mini.terminal").setup()
	require("mini.lightline").setup()
	require("mini.theme").setup()
	require("mini.transparent").setup()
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
