return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').setup()

    require('nvim-treesitter').install {
      'lua',
      'vim',
      'vimdoc',
      'markdown',
      'markdown_inline',
      'python',
      'c',
      'cpp',
    }

    -- Enable native Treesitter highlighting (and optional indentation)
    vim.api.nvim_create_autocmd('FileType', {
      callback = function()
        pcall(vim.treesitter.start)
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
