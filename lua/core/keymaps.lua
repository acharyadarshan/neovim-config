-- Generic keymaps ---------------------------------------------------
local map = vim.keymap.set

-- clear search highlight
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- quickfix with diagnostics
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Diagnostics → Quickfix' })

-- terminal: easier exit
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal-mode' })

-- window navigation (Ctrl-hjkl)
map('n', '<C-h>', '<C-w>h', { desc = 'Go left window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go lower window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go upper window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go right window' })


