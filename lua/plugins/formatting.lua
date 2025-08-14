return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd   = 'ConformInfo',
  keys  = {
    { '<leader>f',
      function() require('conform').format({ async=true, lsp_format='fallback' }) end,
      desc = '[F]ormat buffer' },
  },
  opts = {
    notify_on_error = false,
    format_on_save = function(buf)
      local disabled = { c=true, cpp=true }
      if disabled[vim.bo[buf].filetype] then return nil end
      return { timeout_ms = 500, lsp_format = 'fallback' }
    end,
    formatters_by_ft = {
      lua   = { 'stylua' },
      python= { 'isort', 'black' },
      javascript = { 'prettierd', 'prettier', stop_after_first=true },
      typescript = { 'prettierd', 'prettier', stop_after_first=true },
      c     = { 'clang_format' },
      cpp   = { 'clang_format' },
      tex   = { 'latexindent' },
      plaintex = { 'latexindent' },
      bib   = { 'latexindent' },
    },
  },
}

