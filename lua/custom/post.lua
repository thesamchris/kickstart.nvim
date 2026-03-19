vim.keymap.set('v', '<S-j>', ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set('v', '<S-k>', ":m '<-2<CR>gv=gv", { silent = true })

vim.keymap.set('n', '<leader>ff', function()
  require('telescope.builtin').find_files()
end, { desc = 'Find files' })

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
      buffer = event.buf,
      desc = 'LSP: goto definition',
    })
  end,
})

vim.lsp.config('ts_ls', {})
vim.lsp.enable 'ts_ls'

vim.lsp.config('intelephense', {})
vim.lsp.enable 'intelephense'
