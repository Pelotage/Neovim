-- Render markdown (headings, tables, code blocks, LaTeX math) inside the buffer
return {
  -- https://github.com/MeanderingProgrammer/render-markdown.nvim
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown' },
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-tree/nvim-web-devicons',
  },
  opts = {
    -- math ($...$ and $$...$$) is converted to unicode by the first converter found on PATH
    latex = { enabled = true },
  },
  keys = {
    { '<leader>mr', '<cmd>RenderMarkdown toggle<cr>', desc = 'Toggle rendered markdown' },
  },
}
