require("nvim-treesitter").setup({})

-- FileType rather than BufRead: diffview/fugitive revision buffers
-- (diffview://, fugitive://) are loaded via BufReadCmd with buftype=nowrite,
-- so BufRead never fires for them and they fell back to regex syntax.
local skip_buftypes = { terminal = true, prompt = true, nofile = true, quickfix = true, help = true }

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if skip_buftypes[vim.bo[args.buf].buftype] or args.match == "" then
			return
		end

		-- try to start tree-sitter; not all filetypes have parsers (e.g. fugitiveblame)
		local ok = pcall(vim.treesitter.start, 0)
		if ok then
			-- indentation, provided by nvim-treesitter
			vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		else
			-- optional: clear indentexpr if previously set
			if vim.bo.indentexpr == "v:lua.require'nvim-treesitter'.indentexpr()" then
				vim.bo.indentexpr = ""
			end
		end
	end,
})

vim.keymap.set("n", "[p", function()
	local node = vim.treesitter.get_node()
	if not node then
		return
	end

	local parent = node:parent()
	if not parent then
		return
	end

	local row, col = parent:start()
	vim.api.nvim_win_set_cursor(0, { row + 1, col })
end, { silent = true, desc = "Jump to parent syntax node" })

vim.keymap.set("n", "]p", function()
	local node = vim.treesitter.get_node()
	if not node then
		return
	end

	local child = node:child(0)
	if not child then
		return
	end

	local row, col = child:start()
	vim.api.nvim_win_set_cursor(0, { row + 1, col })
end, { silent = true, desc = "Jump to first child syntax node" })

