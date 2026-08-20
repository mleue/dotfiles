return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require'nvim-treesitter.configs'.setup {
        ensure_installed = { "c", "lua", "vim", "python", "rust", "typescript" },
        sync_install = false,  -- Install parsers synchronously (only applied to `ensure_installed`)
        auto_install = false,  -- Don't automatically install missing parsers
        highlight = { enable = true },
        
        -- Add folding configuration here
        fold = {
          enable = true,
        },
      }
      
      -- Set vim folding options after treesitter setup
      vim.opt.foldmethod = 'expr'
      vim.opt.foldexpr = 'nvim_treesitter#foldexpr()'
      vim.opt.foldenable = false  -- Don't fold by default when opening files
    end,
  },
}
