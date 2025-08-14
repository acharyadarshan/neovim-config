return {
  'neovim/nvim-lspconfig',
  event = 'VimEnter',
  dependencies = {
    { 'mason-org/mason.nvim',             opts = {} },
    { 'mason-org/mason-lspconfig.nvim',   opts = {} },
    { 'WhoIsSethDaniel/mason-tool-installer.nvim', opts = {} },
    { 'j-hui/fidget.nvim',                opts = {} },
    'saghen/blink.cmp',                   -- extends capabilities
  },
  config = function()
    --------------------------------------------------- capabilities ---
    local capabilities = require('blink.cmp').get_lsp_capabilities()

    ------------------------------------------------------ servers -----
    local servers = {
      clangd = {},
      ts_ls  = {},
      pyright= {},
      lua_ls = {
        settings = {
          Lua = {
            diagnostics = { globals = { 'vim' } },
            completion  = { callSnippet = 'Replace' },
          },
        },
      },
    }

    ------------------------------------------------ mason install -----
    local ensure = vim.tbl_keys(servers)
    require('mason-tool-installer').setup({ ensure_installed = ensure })

    ------------------------------------------------ lsp-attach -------
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp-keymaps', { clear=true }),
      callback = function(ev)
        local map = function(lhs, rhs, desc)
          vim.keymap.set('n', lhs, rhs,
            { buffer = ev.buf, desc = 'LSP: '..desc })
        end
        map('grd', require('telescope.builtin').lsp_definitions,  'Definitions')
        map('grr', require('telescope.builtin').lsp_references,   'References')
        map('grn', vim.lsp.buf.rename,                            'Rename')
        map('gra', vim.lsp.buf.code_action,                       'Code action')
      end,
    })

    ------------------------------------------ setup every server -----
    local lspconfig = require('lspconfig')
    for name, opts in pairs(servers) do
      opts.capabilities = vim.tbl_deep_extend('force', {}, capabilities, opts.capabilities or {})
      lspconfig[name].setup(opts)
    end

    ------------------------------------- diagnostics appearance ------
    vim.diagnostic.config({
      severity_sort = true,
      float  = { border = 'rounded' },
      signs  = vim.g.have_nerd_font and {
        text = {
          [vim.diagnostic.severity.ERROR] = '󰅚 ',
          [vim.diagnostic.severity.WARN ] = '󰀪 ',
          [vim.diagnostic.severity.INFO ] = '󰋽 ',
          [vim.diagnostic.severity.HINT ] = '󰌶 ',
        },
      } or {},
    })
  end,
}

