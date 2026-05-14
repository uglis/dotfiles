return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter").setup({})

      -- Install essential parsers on first load
      pcall(require("nvim-treesitter").install, {
        "bash", "c", "cpp", "diff", "go", "gomod",
        "java", "json", "lua", "make",
        "markdown", "markdown_inline", "python", "query",
        "regex", "rust", "toml", "vim", "vimdoc",
        "yaml",
      })

      -- Enable treesitter highlighting for all buffers
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
          if vim.treesitter.indentexpr then
            vim.wo.indentexpr = "v:lua.vim.treesitter.indentexpr()"
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost" },
    opts = { max_lines = 3, trim_scope = "outer" },
  },
}
