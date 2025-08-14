-- kickstart-nvim/init.lua -------------------------------------------
-- Entry point: set up core, then bootstrap plugins via Lazy

require('core.leader')      -- mapleader, colours, nerd-font flag
require('core.options')     -- `vim.o`, `vim.opt`
require('core.keymaps')     -- generic keymaps
require('core.autocmds')    -- highlight-on-yank, etc.

-- ── plugin manager bootstrap ───────────────────────────────────────
require('plugins.lazy')     -- clones & prepends lazy.nvim if needed

-- Load every plugin spec inside lua/plugins/
require('lazy').setup({ { import = 'plugins' } }, {
  ui = { icons = vim.g.have_nerd_font and {} or {
    cmd = '⌘', config='🛠', event='📅', ft='📂', init='⚙', keys='🗝',
    plugin='🔌', runtime='💻', require='🌙', source='📄', start='🚀',
    task='📌', lazy='💤 ',
  }},
})
----------------------------------------------------------------------

