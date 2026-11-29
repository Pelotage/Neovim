-- Live markdown preview in the browser (full KaTeX math rendering)
return {
  -- https://github.com/iamcco/markdown-preview.nvim
  'iamcco/markdown-preview.nvim',
  ft = { 'markdown' },
  cmd = { 'MarkdownPreview', 'MarkdownPreviewStop', 'MarkdownPreviewToggle' },
  build = 'cd app && npm install',
  init = function()
    vim.g.mkdp_filetypes = { 'markdown' }
    vim.g.mkdp_echo_preview_url = 1 -- print the URL too, in case the browser doesn't open
    if vim.fn.has('wsl') == 1 then
      -- xdg-open can't reach the Windows browser from WSL; explorer.exe opens the URL in your default one
      vim.cmd([[
        function! MkdpOpenWsl(url)
          call jobstart(['explorer.exe', a:url])
        endfunction
      ]])
      vim.g.mkdp_browserfunc = 'MkdpOpenWsl'
    end
  end,
  keys = {
    { '<leader>mp', '<cmd>MarkdownPreviewToggle<cr>', ft = 'markdown', desc = 'Toggle browser markdown preview' },
  },
}
