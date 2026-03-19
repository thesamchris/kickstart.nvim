return {
  {
    'stevearc/conform.nvim',
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.javascript = { 'prettierd', 'prettier', stop_after_first = true }
      opts.formatters_by_ft.php = { 'pint' }
    end,
  },
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}

      if not vim.tbl_contains(opts.ensure_installed, 'intelephense') then
        table.insert(opts.ensure_installed, 'intelephense')
      end
    end,
  },
}
