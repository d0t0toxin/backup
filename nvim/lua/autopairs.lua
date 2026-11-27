-- init.lua
vim.pack.add({
  'https://github.com/windwp/nvim-autopairs',
})

require('nvim-autopairs').setup({
  check_ts = true,                      -- use treesitter to avoid pairing in strings/comments
  disable_filetype = { 'TelescopePrompt', 'vim' },
  fast_wrap = {},                       -- enables <M-e> to wrap text with a pair
})
