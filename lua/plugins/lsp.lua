return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- server opts
      opts.servers = {
        ["*"] = {
          keys = {
            -- disable default keymaps

            { "<leader>ca", false },
            { "<leader>cA", false },
            { "<leader>cc", false },
            { "<leader>cC", false },
            { "<leader>cR", false },
            { "<leader>cr", false },
            { "<leader>cl", false },

            -- vtsls

            { "<leader>cD", false },
            { "<leader>cM", false },
            { "<leader>co", false },
            { "<leader>cu", false },
            { "<leader>cV", false },

            -- conditional keymaps

            { "<leader>la", vim.lsp.buf.code_action, desc = "Code Action", has = "codeAction" },
            { "<leader>lA", LazyVim.lsp.action.source, desc = "Source Action", has = "codeAction" },
            { "<leader>lc", vim.lsp.codelens.run, desc = "Run Codelens", has = "codeLens" },
            {
              "<leader>lC",
              vim.lsp.codelens.refresh,
              desc = "Refresh & Display Codelens",
              mode = { "n" },
              has = "codeLens",
            },
            {
              "<leader>lR",
              Snacks.rename.rename_file,
              desc = "Rename File",
              mode = { "n" },
              has = { "workspace/didRenameFiles", "workspace/willRenameFiles" },
            },
            { "<leader>lr", vim.lsp.buf.rename, desc = "Rename", has = "rename" },
          },
        },
        vtsls = {
          keys = {
            {
              "<leader>lo",
              LazyVim.lsp.action["source.organizeImports"],
              desc = "Organize Imports",
            },
            {
              "<leader>lM",
              LazyVim.lsp.action["source.addMissingImports.ts"],
              desc = "Add missing imports",
            },
            {
              "<leader>lu",
              LazyVim.lsp.action["source.removeUnused.ts"],
              desc = "Remove unused imports",
            },
            {
              "<leader>lD",
              LazyVim.lsp.action["source.fixAll.ts"],
              desc = "Fix all diagnostics",
            },
            {
              "<leader>lV",
              function()
                LazyVim.lsp.execute({ command = "typescript.selectTypeScriptVersion" })
              end,
              desc = "Select TS workspace version",
            },
          },
          settings = {
            typescript = {
              inlayHints = nil,
              -- inlayHints = {
              --   parameterNames = { enabled = "literals" },
              --   parameterTypes = { enabled = true },
              --   variableTypes = { enabled = true },
              --   propertyDeclarationTypes = { enabled = true },
              --   functionLikeReturnTypes = { enabled = true },
              --   enumMemberValues = { enabled = true },
              -- },
            },
          },
        },
      }
    end,
  },
  {
    "stevearc/conform.nvim",
    enabled = true,
    keys = {
      { "<leader>cF", false },
      { "<leader>cf", false },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylelua" },
        javascript = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd", "eslint_d" }
        end,
        typescript = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd", "eslint_d" }
        end,
        javascriptreact = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd", "eslint_d" }
        end,
        typescriptreact = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd", "eslint_d" }
        end,
        json = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd" }
        end,
        jsonc = function(bufnr)
          local bufname = vim.api.nvim_buf_get_name(bufnr)
          if bufname ~= "" and vim.fs.root(bufname, { "biome.jsonc", "biome.json" }) then
            return { "biome", "biome-organize-imports" }
          end
          return { "prettierd" }
        end,
        sql = { "pg_format" },
        toml = { "taplo" },
        terraform = { "tofu_fmt" },
        ["terraform-vars"] = { "tofu_fmt" },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    enabled = true,
    opts = {
      linters_by_ft = {
        javascript = { "biomejs", "eslint_d" },
        typescript = { "biomejs", "eslint_d" },
        javascriptreact = { "biomejs", "eslint_d" },
        typescriptreact = { "biomejs", "eslint_d" },
        json = { "biomejs" },
        jsonc = { "biomejs" },
      },
      linters = {
        biomejs = {
          condition = function(filename)
            if type(filename) ~= "string" or filename == "" then return false end
            return vim.fs.root(filename, { "biome.jsonc", "biome.json" }) ~= nil
          end,
        },
        eslint_d = {
          condition = function(filename)
            if type(filename) ~= "string" or filename == "" then return false end
            return vim.fs.root(filename, { "biome.jsonc", "biome.json" }) == nil
          end,
        },
      },
    },
  },
  {
    "folke/trouble.nvim",
    keys = {
      { "<leader>cs", false },
      { "<leader>cS", false },
      { "<leader>cs", false },
      { "<leader>cS", false },
    },
  },
}
