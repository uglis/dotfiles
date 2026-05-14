return {
  -- [[ Mason: LSP server manager ]]
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    cmd = "Mason",
    config = true,
  },

  -- [[ Mason ↔ lspconfig bridge ]]
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "clangd",      -- C/C++
        "pyright",     -- Python
        "gopls",       -- Go
        "rust_analyzer", -- Rust
        "jdtls",       -- Java
        "lua_ls",      -- Lua
        "bashls",      -- Bash
      },
    },
  },

  -- [[ LSP config ]]
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- Global capabilities for completion support
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })

      -- LSP keymaps (set on LspAttach)
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local map = vim.keymap.set
          local opts = { buffer = args.buf }

          map("n", "K", vim.lsp.buf.hover, opts)
          map("n", "gd", vim.lsp.buf.definition, opts)
          map("n", "gD", vim.lsp.buf.declaration, opts)
          map("n", "gi", vim.lsp.buf.implementation, opts)
          map("n", "gr", vim.lsp.buf.references, opts)
          map("n", "gt", vim.lsp.buf.type_definition, opts)
          map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          map("n", "<leader>rn", vim.lsp.buf.rename, opts)
          map("n", "<leader>cl", vim.lsp.codelens.run, opts)
          map("v", "<leader>ca", vim.lsp.buf.code_action, opts)
        end,
      })
    end,
  },

  -- [[ Conform: formatting ]]
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
        python = { "ruff_format" },
        go = { "gofumpt", "goimports" },
        rust = { "rustfmt" },
        java = { "google_java_format" },
        lua = { "stylua" },
        bash = { "shfmt" },
      },
      format_on_save = {
        timeout_ms = 5000,
        lsp_fallback = true,
      },
    },
  },

  -- [[ nvim-lint: async linting ]]
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        python = { "ruff" },
        go = { "staticcheck" },
      }

      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
