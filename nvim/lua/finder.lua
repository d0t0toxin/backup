-- Build the optional fzf-native sorter whenever it is installed or updated.
-- Must be defined BEFORE vim.pack.add().
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
      vim.system({ 'make' }, { cwd = ev.data.path }):wait()
    end
  end,
})

vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim',                    -- required dependency
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim', -- optional, faster sorting
})

local telescope = require('telescope')
telescope.setup({})
pcall(telescope.load_extension, 'fzf')  -- won't error if the build failed

-- Directory Neovim was started in; remembered once at startup
local start_dir = vim.uv.cwd()

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', function() builtin.find_files({ cwd = start_dir }) end, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', function() builtin.live_grep({ cwd = start_dir }) end,  { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers,   { desc = 'Buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help tags' })
