-- ~/.config/nvim/lua/plugins/blink.lua
return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  version = "1.*",
  dependencies = {
    { "L3MON4D3/LuaSnip", version = "2.*" },
    "folke/lazydev.nvim", -- <— required for the provider below
  },
  opts = {
    sources = {
      default = { "lsp", "path", "snippets", "lazydev" },
      providers = {
        lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
      },
    },
    -- …your other blink options…
  },
}
