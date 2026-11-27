vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Keymaps
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

local opt = vim.opt

-- theme
vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })
vim.cmd.colorscheme("gruvbox")

-- plugin configuration
require('treesitter')
require('finder')
require('autopairs')

-- UI
opt.number = true            -- show line numbers
opt.relativenumber = true    -- relative line numbers
opt.signcolumn = "yes"       -- always show sign column (no layout jumps)
opt.termguicolors = true     -- true color support
opt.scrolloff = 8            -- keep context lines above/below cursor
opt.wrap = false             -- no line wrapping
opt.showmode = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true         -- spaces instead of tabs
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true         -- case-sensitive if you type a capital
opt.hlsearch = true
opt.incsearch = true

-- Behavior
opt.clipboard = "unnamedplus"  -- use system clipboard
opt.mouse = "a"                -- enable mouse
opt.undofile = true            -- persistent undo
opt.swapfile = false
opt.updatetime = 250
opt.timeoutlen = 400

-- move faster MF
vim.keymap.set({ 'n', 'v' }, 'J', '5j', { desc = 'Down 5 lines' })
vim.keymap.set({ 'n', 'v' }, 'K', '5k', { desc = 'Up 5 lines' })

-- Netrw settings
vim.g.netrw_banner = 0          -- hide the banner
vim.g.netrw_winsize = 25        -- width of the sidebar (percent)
vim.g.netrw_browse_split = 0    -- open files in the same window
vim.g.netrw_keepdir = 0         -- keep current dir in sync with the browsing dir

-- Buffer navigation
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Keep selection when indenting in visual mode
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Autocommands
local augroup = vim.api.nvim_create_augroup("BasicConfig", { clear = true })

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})

-- Restore last cursor position when reopening a file
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(0) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- make the file executable
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- run the current file as node%
vim.keymap.set("n", "<leader>r", ":w<CR>:!node %<CR>", { desc = "Run current JS file with node" })

-- rename the word under the cursor
vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")

-- alt+enter to go to the new line whereever the cursor is
vim.keymap.set("i", "<M-CR>", "<C-o>o", { desc = "New line below" })

-- abbreviation
vim.cmd([[cnoreabbrev <expr> ch (getcmdtype() == ':' && getcmdline() == 'ch') ? 'checkhealth' : 'ch']])
