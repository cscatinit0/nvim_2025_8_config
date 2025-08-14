-- ======================
-- Minimal C dev setup
-- ======================

-- Auto-install packer if not installed
local fn = vim.fn
local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
  print("Installing packer.nvim...")
  fn.system({ "git", "clone", "--depth", "1", "https://github.com/wbthomason/packer.nvim", install_path })
  vim.cmd([[packadd packer.nvim]])
end

-- ======================
-- Plugins
-- ======================
require("packer").startup(function(use)
  use("wbthomason/packer.nvim")

  -- LSP
  use("neovim/nvim-lspconfig")

  -- Autocompletion
  use("hrsh7th/nvim-cmp")
  use("hrsh7th/cmp-nvim-lsp")

  -- Snippets
  use("L3MON4D3/LuaSnip")
  use("saadparwaiz1/cmp_luasnip")

  use("folke/tokyonight.nvim")
  use("olimorris/onedarkpro.nvim")
  use("tomasiser/vim-code-dark")
end)

-- ======================
-- Basic editor settings
-- ======================
vim.o.number = true
vim.o.termguicolors = true
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.g.mapleader = " "

--vim.cmd([[colorscheme tokyonight-night]])
--vim.cmd([[colorscheme  codedark]])
--vim.cmd([[colorscheme  quiet]])
vim.cmd([[
"colorscheme  mycolors
"colorscheme  codedark
colorscheme  my_codedark
set nowrap]])
vim.cmd([[set virtualedit=all]])
--vim.cmd([[set signcolumn=number]])
vim.cmd([[set signcolumn=yes]])
vim.api.nvim_set_hl(0, "SignColumn", { bg = "#2e3440" })

--vim.cmd([[ let $NVIM_TUI_ENABLE_CURSOR_SHAPE=1 ]])
vim.opt.guicursor = "n-v-c-sm:block-blinkon500-blinkoff500,i-ci-ve:ver25-blinkon500-blinkoff500,r-cr-o:hor20-blinkon500"
--   To disable cursor-styling, reset the option: >vim
-- 		set guicursor=
-- 
-- <	To enable mode shapes, "Cursor" highlight, and blinking: >vim
-- 		set guicursor=n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50
-- 		  \,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor
-- 		  \,sm:block-blinkwait175-blinkoff150-blinkon175
-- 
-- <	The option is a comma-separated list of parts.  Each part consists of a
-- 	mode-list and an argument-list:
-- 		mode-list:argument-list,mode-list:argument-list,..
-- 	The mode-list is a dash separated list of these modes:
-- 		n	Normal mode
-- 		v	Visual mode
-- 		ve	Visual mode with 'selection' "exclusive" (same as 'v',
-- 			if not specified)
-- 		o	Operator-pending mode
-- 		i	Insert mode
-- 		r	Replace mode
-- 		c	Command-line Normal (append) mode
-- 		ci	Command-line Insert mode
-- 		cr	Command-line Replace mode
-- 		sm	showmatch in Insert mode
-- 		t	Terminal mode
-- 		a	all modes
-- 	The argument-list is a dash separated list of these arguments:
-- 		hor{N}	horizontal bar, {N} percent of the character height
-- 		ver{N}	vertical bar, {N} percent of the character width
-- 		block	block cursor, fills the whole character
-- 			- Only one of the above three should be present.
-- 			- Default is "block" for each mode.
-- 		blinkwait{N}				*cursor-blinking*
-- 		blinkon{N}
-- 		blinkoff{N}
-- 			blink times for cursor: blinkwait is the delay before
-- 			the cursor starts blinking, blinkon is the time that
-- 			the cursor is shown and blinkoff is the time that the
-- 			cursor is not shown.  Times are in msec.  When one of
-- 			the numbers is zero, there is no blinking. E.g.: >vim
-- 				set guicursor=n:blinkon0
-- <
-- 			Default is "blinkon0" for each mode.
-- 		{group-name}
-- 			Highlight group that decides the color and font of the
-- 			cursor.
-- 			In the |TUI|:
-- 			- |inverse|/reverse and no group-name are interpreted
-- 			  as "host-terminal default cursor colors" which
-- 			  typically means "inverted bg and fg colors".
-- 	 	- |ctermfg| and |guifg| are ignored.
-- 		{group-name}/{group-name}
-- 			Two highlight group names, the first is used when
-- 			no language mappings are used, the other when they
-- 			are. |language-mapping|
-- 
-- 	Examples of parts:
-- 	   n-c-v:block-nCursor	In Normal, Command-line and Visual mode, use a
-- 				block cursor with colors from the "nCursor"
-- 				highlight group
-- 	   n-v-c-sm:block,i-ci-ve:ver25-Cursor,r-cr-o:hor20
-- 				In Normal et al. modes, use a block cursor
-- 				with the default colors defined by the host
-- 			 terminal.  In Insert-like modes, use
-- 				a vertical bar cursor with colors from
-- 				"Cursor" highlight group.  In Replace-like
--  			modes, use an underline cursor with
-- 				default colors.
-- 	   i-ci:ver30-iCursor-blinkwait300-blinkon200-blinkoff150
-- 				In Insert and Command-line Insert mode, use a
-- 				30% vertical bar cursor with colors from the
-- 				"iCursor" highlight group.  Blink a bit
-- 				faster.
-- 
-- 	The 'a' mode is different.  It will set the given argument-list for
-- 	all modes.  It does not reset anything to defaults.  This can be used
-- 	to do a common setting for all modes.  For example, to switch off
-- 	blinking: "a:blinkon0"
-- 
-- 	Examples of cursor highlighting: >vim
--
vim.cmd([[
 	    highlight Cursor gui=reverse guifg=NONE guibg=NONE
	    highlight Cursor gui=NONE guifg=bg guibg=fg
]])
-- <                                                            
 -- Define highlight group
vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "#ff5555" })

-- Add match for trailing spaces
vim.fn.matchadd("ExtraWhitespace", "\\s\\+$")



-- Helper for keymaps
local function map(mode, lhs, rhs, opts)
  opts = opts or { noremap = true, silent = true }
  vim.api.nvim_set_keymap(mode, lhs, rhs, opts)
end

-- ======================
-- nvim-cmp setup
-- ======================
local cmp_ok, cmp = pcall(require, "cmp")
if cmp_ok then
  local luasnip = require("luasnip")
  cmp.setup({
    snippet = {
      expand = function(args) luasnip.lsp_expand(args.body) end,
    },
    mapping = {
      ["<C-p>"] = cmp.mapping.select_prev_item(),
      ["<C-n>"] = cmp.mapping.select_next_item(),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<CR>"] = cmp.mapping.confirm({ select = true }),
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
        else fallback() end
      end, { "i", "s" }),
      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then luasnip.jump(-1)
        else fallback() end
      end, { "i", "s" }),
    },
    sources = {
      { name = "nvim_lsp" },
      { name = "luasnip" },
    },
  })
end

-- ======================
-- LSP setup (clangd)
-- ======================
local lsp_ok, lspconfig = pcall(require, "lspconfig")
if lsp_ok then
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  local cmp_lsp_ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
  if cmp_lsp_ok then
    capabilities = cmp_lsp.default_capabilities(capabilities)
  end

  local on_attach = function(_, bufnr)
    local function buf_map(mode, lhs, rhs)
      vim.api.nvim_buf_set_keymap(bufnr, mode, lhs, rhs, { noremap = true, silent = true })
    end
    buf_map("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
    buf_map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
    buf_map("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>")
    buf_map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")
    buf_map("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
    buf_map("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>")

    -- Format with Ctrl+K, D
    buf_map("n", "<C-k><C-d>", "<cmd>lua vim.lsp.buf.format({ async = true })<CR>")
  end

  lspconfig.clangd.setup({
    on_attach = on_attach,
    capabilities = capabilities,
    cmd = { "clangd" }, -- make sure clangd is installed
  })
end

-- Diagnostics navigation
map("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<CR>")
map("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<CR>")
map("n", "<leader>e", "<cmd>lua vim.diagnostic.open_float()<CR>")
map("n", "<leader>q", "<cmd>lua vim.diagnostic.setloclist()<CR>")
map("n", "<leader>w", "<cmd>lua vim.diagnostic.setqflist()<CR>")

-- ======================
-- First run helper
-- ======================
vim.cmd([[
  augroup packer_first_run
    autocmd!
    autocmd User PackerComplete ++once echo "Plugins installed! Restart Neovim."
  augroup END
]])

 -- Show diagnostics in a floating window on hover
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end
})


-- Function: Open diagnostics in location list
--function _G.open_diagnostics_list()
--  vim.diagnostic.setloclist({ open = true })
--end
--
---- Keymap: Press <leader>q to open error list
----vim.keymap.set("n", "<leader>e", open_diagnostics_list, { noremap = true, silent = true })
--vim.keymap.set("n", "<leader>e", open_diagnostics_list, { noremap = true, silent = true })



