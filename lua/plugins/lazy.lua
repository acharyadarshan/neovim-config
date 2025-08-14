-- Clones folke/lazy.nvim if missing and prepends to rtp -------------
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({ 'git', 'clone', '--filter=blob:none',
                  '--branch=stable', 'https://github.com/folke/lazy.nvim',
                  lazypath })
end
vim.opt.rtp:prepend(lazypath)
return {}   -- not a plugin spec itself
----------------------------------------------------------------------

