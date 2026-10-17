return {
  {
    -- `main` is the maintained rewrite; `master` is frozen and no longer supports
    -- current Neovim. Requires the tree-sitter CLI to build parsers.
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,  -- the plugin does not support lazy-loading
    build = ':TSUpdate',
    config = function()
      local parsers = { "c", "lua", "vim", "vimdoc", "query", "python", "rust", "typescript" }
      require('nvim-treesitter').install(parsers)

      -- Highlighting and folding are now enabled per buffer via Neovim's built-in API
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.wo.foldmethod = 'expr'
            vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          end
        end,
      })
      vim.opt.foldenable = false  -- Don't fold by default when opening files
    end,
  },
}
