-- Editor options ----------------------------------------------------
local o, opt = vim.o, vim.opt

o.number         = true
o.relativenumber = true
o.mouse          = 'a'
o.showmode       = false
o.breakindent    = true
o.undofile       = true
o.ignorecase     = true
o.smartcase      = true
o.signcolumn     = 'yes'
o.updatetime     = 250
o.timeoutlen     = 300
o.splitright, o.splitbelow = true, true
o.list           = true
opt.listchars    = { tab = '» ', trail = '·', nbsp = '␣' }
o.inccommand     = 'split'
o.cursorline     = true
o.scrolloff      = 10
o.confirm        = true

-- share clipboard after UI is up (avoids startup cost)
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
----------------------------------------------------------------------

