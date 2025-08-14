-- Autocommands ------------------------------------------------------
local aug = vim.api.nvim_create_augroup

-- highlight yanked text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Briefly highlight yanked text',
  group = aug('highlight-yank', { clear = true }),
  callback = function() vim.highlight.on_yank() end,
})
----------------------------------------------------------------------

