return {
  'saghen/blink.cmp',
  version = '1.*',
  event   = 'VimEnter',
  dependencies = {
    { 'L3MON4D3/LuaSnip', version = '2.*', build = (vim.fn.executable('make') == 1) and 'make install_jsregexp' or nil },
    'folke/lazydev.nvim', -- lua-ls runtime annotations
  },
  opts = {
    keymap = { preset = 'default' },
    appearance = { nerd_font_variant = 'mono' },
    signature  = { enabled = true },
    completion = { documentation = { auto_show=false } },
    sources    = { default = { 'lsp', 'path', 'snippets', 'lazydev' } },
    snippets   = { preset  = 'luasnip' },
    fuzzy      = { implementation = 'lua' },
  },
}

